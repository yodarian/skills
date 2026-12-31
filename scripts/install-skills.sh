#!/usr/bin/env bash
set -euo pipefail

# Install skills from this checkout into the project it is run from.
# Run it from the project's root; see --help.

if ((BASH_VERSINFO[0] < 4)); then
  echo "error: bash 4 or newer is required" >&2
  exit 1
fi

REPO="$(cd "$(dirname "$0")/.." && pwd)"
PROJECT="$(pwd -P)"
EXPERIMENTS_BUCKET="experiments"
MANIFEST_NAME=".install-skills-manifest"
LOCK_FILES=("$PROJECT/skills-lock.json" "$PROJECT/skill-lock.json")

usage() {
  cat <<'EOF'
Usage: install-skills.sh [--all] [--copy] [--target agents|claude|both]

Run from the root of the project that should receive the skills.

  --all            Skip the selection list and install every skill outside the
                   experiments bucket. Installed experiments are refreshed, and
                   nothing is removed except stale links.
  --copy           Copy skill folders instead of symlinking them.
  --target <dir>   agents (.agents/skills), claude (.claude/skills) or both.
                   Without it the script asks (interactive) or uses agents.
  -h, --help       Show this help.

Skills listed in the project's skills-lock.json (installed by npx) are never
overwritten or removed.
EOF
}

all=0
copy=0
target_arg=''
while (($#)); do
  case "$1" in
    --all) all=1 ;;
    --copy) copy=1 ;;
    --target)
      shift
      target_arg="${1:-}"
      ;;
    -h | --help)
      usage
      exit 0
      ;;
    *)
      echo "error: unknown argument '$1'" >&2
      usage >&2
      exit 1
      ;;
  esac
  shift
done

case "$target_arg" in
  '' | agents | claude | both) ;;
  *)
    echo "error: --target must be agents, claude or both" >&2
    exit 1
    ;;
esac

interactive=0
if [[ -t 0 && -t 1 ]]; then
  interactive=1
fi

if ((!all && !interactive)); then
  echo "error: no terminal available; pass --all to install without a selection list" >&2
  exit 1
fi

# --- Discovery -------------------------------------------------------------

declare -a names=() srcs=() skill_buckets=() bucket_names=() selected=()
declare -A index_of=() protected=()

while IFS= read -r -d '' skill_md; do
  src="$(dirname "$skill_md")"
  name="$(basename "$src")"
  bucket="$(basename "$(dirname "$src")")"

  if [[ -n "${index_of[$name]:-}" ]]; then
    echo "error: skill name '$name' exists in more than one bucket" >&2
    exit 1
  fi

  index_of[$name]=${#names[@]}
  names+=("$name")
  srcs+=("$src")
  skill_buckets+=("$bucket")
  selected+=(0)

  if ((${#bucket_names[@]} == 0)) || [[ "${bucket_names[-1]}" != "$bucket" ]]; then
    bucket_names+=("$bucket")
  fi
done < <(find "$REPO/skills" -mindepth 3 -maxdepth 3 -type f -name SKILL.md -print0 | sort -z)

if ((${#names[@]} == 0)); then
  echo "error: no skills found in $REPO/skills" >&2
  exit 1
fi

# --- Existing installs -----------------------------------------------------

dir_for() {
  case "$1" in
    agents) printf '%s' "$PROJECT/.agents/skills" ;;
    claude) printf '%s' "$PROJECT/.claude/skills" ;;
  esac
}

lock_skill_names() {
  if command -v jq >/dev/null 2>&1; then
    jq -r '(.skills // {}) | keys[]' "$1"
  elif command -v python3 >/dev/null 2>&1; then
    python3 -c 'import json, sys
for name in json.load(open(sys.argv[1])).get("skills") or {}:
    print(name)' "$1"
  else
    grep -oE '^ {4}"[^"]+": *\{' "$1" | sed -E 's/^ *"([^"]+)".*/\1/'
  fi
}

# Skills that npx installed belong to it, so they stay untouched.
for lock in "${LOCK_FILES[@]}"; do
  [[ -f "$lock" ]] || continue
  while IFS= read -r name; do
    if [[ -n "$name" ]]; then
      protected[$name]=1
    fi
  done < <(lock_skill_names "$lock" 2>/dev/null || true)
done

manifest_has() {
  [[ -f "$1/$MANIFEST_NAME" ]] && grep -qxF -- "$2" "$1/$MANIFEST_NAME"
}

manifest_add() {
  manifest_has "$1" "$2" || printf '%s\n' "$2" >>"$1/$MANIFEST_NAME"
}

manifest_remove() {
  local file="$1/$MANIFEST_NAME"
  [[ -f "$file" ]] || return 0
  grep -vxF -- "$2" "$file" >"$file.tmp" || true
  if [[ -s "$file.tmp" ]]; then
    mv "$file.tmp" "$file"
  else
    rm -f "$file.tmp" "$file"
  fi
}

# Ours: a symlink into this checkout, or a copy recorded in the manifest.
is_managed() {
  local path="$1/$2"
  if [[ -L "$path" ]]; then
    [[ "$(readlink "$path")" == "$REPO/skills/"* ]]
  else
    [[ -d "$path" ]] && manifest_has "$1" "$2"
  fi
}

# Installed skills start out checked, in either target.
for i in "${!names[@]}"; do
  for target in agents claude; do
    if is_managed "$(dir_for "$target")" "${names[$i]}" && [[ -z "${protected[${names[$i]}]:-}" ]]; then
      selected[i]=1
    fi
  done
done

# --- Selection -------------------------------------------------------------

terminal_active=0

init_terminal() {
  printf '\033[?1049h\033[?25l\033[2J'
  terminal_active=1
}

restore_terminal() {
  if ((terminal_active)); then
    printf '\033[?25h\033[?1049l'
    terminal_active=0
  fi
}

trap restore_terminal EXIT
trap 'exit 130' INT TERM

cancel() {
  restore_terminal
  echo "Cancelled."
  exit 0
}

# Sets KEY to up, down, space, enter, quit or other.
read_key() {
  local key rest=''
  IFS= read -rsn1 key || {
    KEY=quit
    return 0
  }
  case "$key" in
    $'\x1b')
      IFS= read -rsn2 -t 0.05 rest || rest=''
      case "$rest" in
        '[A') KEY=up ;;
        '[B') KEY=down ;;
        *) KEY=other ;;
      esac
      ;;
    k) KEY=up ;;
    j) KEY=down ;;
    ' ') KEY=space ;;
    '') KEY=enter ;;
    q | Q) KEY=quit ;;
    *) KEY=other ;;
  esac
}

# An empty bucket means every skill outside the experiments bucket.
in_group() {
  if [[ -z "$1" ]]; then
    [[ "${skill_buckets[$2]}" != "$EXPERIMENTS_BUCKET" ]]
  else
    [[ "${skill_buckets[$2]}" == "$1" ]]
  fi
}

# Sets GSTATE to 0 (none), 1 (all) or 2 (some) selected in the group.
group_state() {
  local i total=0 on=0
  for i in "${!names[@]}"; do
    if in_group "$1" "$i"; then
      total=$((total + 1))
      if ((selected[i])); then
        on=$((on + 1))
      fi
    fi
  done

  if ((on == 0)); then
    GSTATE=0
  elif ((on == total)); then
    GSTATE=1
  else
    GSTATE=2
  fi
}

set_group() {
  local i value=1
  group_state "$1"
  if ((GSTATE == 1)); then
    value=0
  fi
  for i in "${!names[@]}"; do
    if in_group "$1" "$i"; then
      selected[i]=$value
    fi
  done
}

# Body rows: a bucket header (toggles its group), a label for the experiments
# header (not toggleable), or a skill. Navigable rows get a 1-based nav index;
# nav index 0 is Select All.
declare -a rows_kind=() rows_ref=() row_nav=()
nav_count=0

for bucket in "${bucket_names[@]}"; do
  if [[ "$bucket" == "$EXPERIMENTS_BUCKET" ]]; then
    rows_kind+=(label)
    row_nav+=(0)
  else
    nav_count=$((nav_count + 1))
    rows_kind+=(bucket)
    row_nav+=("$nav_count")
  fi
  rows_ref+=("$bucket")

  for i in "${!names[@]}"; do
    if [[ "${skill_buckets[$i]}" == "$bucket" ]]; then
      nav_count=$((nav_count + 1))
      rows_kind+=(skill)
      rows_ref+=("$i")
      row_nav+=("$nav_count")
    fi
  done
done

declare -a nav_rows=()
for r in "${!rows_kind[@]}"; do
  if ((row_nav[r] > 0)); then
    idx="${row_nav[$r]}"
    nav_rows[idx]=$r
  fi
done

cursor=0
top=0

checkbox() {
  case "$1" in
    1) MARK='[x]' ;;
    2) MARK='[-]' ;;
    *) MARK='[ ]' ;;
  esac
}

draw() {
  local rows visible r i ref want count=0 cursor_line=0 prefix
  local -a body=()

  rows="$(tput lines 2>/dev/null || echo 24)"
  visible=$((rows - 6))
  if ((visible < 5)); then
    visible=5
  fi

  for i in "${!names[@]}"; do
    if ((selected[i])); then
      count=$((count + 1))
    fi
  done

  for r in "${!rows_kind[@]}"; do
    ref="${rows_ref[$r]}"
    prefix='  '
    if ((row_nav[r] > 0 && row_nav[r] == cursor)); then
      prefix=$'\033[36m>\033[0m '
      cursor_line=$r
    fi

    case "${rows_kind[$r]}" in
      label)
        body+=("$(printf '  \033[1m%s\033[0m (select individually)' "$ref")")
        ;;
      bucket)
        group_state "$ref"
        checkbox "$GSTATE"
        body+=("$(printf '%s%s \033[1m%s\033[0m' "$prefix" "$MARK" "$ref")")
        ;;
      skill)
        checkbox "${selected[$ref]}"
        local suffix=''
        if [[ -n "${protected[${names[$ref]}]:-}" ]]; then
          suffix=' (managed by npx, left alone)'
        fi
        body+=("$(printf '  %s%s %s%s' "$prefix" "$MARK" "${names[$ref]}" "$suffix")")
        ;;
    esac
  done

  # Keep the cursor row (and the header above it) in view.
  want=$((cursor_line > 0 ? cursor_line - 1 : 0))
  if ((cursor == 0)); then
    top=0
  elif ((want < top)); then
    top=$want
  elif ((cursor_line >= top + visible)); then
    top=$((cursor_line - visible + 1))
  fi

  printf '\033[H'
  printf 'Select skills to install (Space: toggle, Enter: continue, q: cancel)\033[K\n\033[K\n'
  if ((cursor == 0)); then
    printf '\033[36m>\033[0m '
  else
    printf '  '
  fi
  group_state ""
  checkbox "$GSTATE"
  printf '%s Select All (%s/%s, experiments excluded)\033[K\n' "$MARK" "$count" "${#names[@]}"
  printf '  -------------------------------------\033[K\n'

  for ((r = top; r < top + visible; r++)); do
    if ((r < ${#body[@]})); then
      printf '%s\033[K\n' "${body[$r]}"
    else
      printf '\033[K\n'
    fi
  done

  if ((top + visible < ${#body[@]})); then
    printf '  (%s more below)' "$((${#body[@]} - top - visible))"
  elif ((top > 0)); then
    printf '  (%s more above)' "$top"
  fi
  printf '\033[K\033[J'
}

toggle_current() {
  local row kind ref
  if ((cursor == 0)); then
    set_group ""
    return 0
  fi

  row="${nav_rows[$cursor]}"
  kind="${rows_kind[$row]}"
  ref="${rows_ref[$row]}"
  case "$kind" in
    bucket) set_group "$ref" ;;
    skill) selected[ref]=$((1 - selected[ref])) ;;
  esac
}

select_skills() {
  while true; do
    draw
    read_key
    case "$KEY" in
      up)
        if ((cursor > 0)); then
          cursor=$((cursor - 1))
        fi
        ;;
      down)
        if ((cursor < nav_count)); then
          cursor=$((cursor + 1))
        fi
        ;;
      space) toggle_current ;;
      enter) return 0 ;;
      quit) cancel ;;
    esac
  done
}

choose_target() {
  local choice=0 i prefix mark
  local -a options=(".agents/skills  (Codex, Copilot and other Agent Skills harnesses)" ".claude/skills  (Claude Code)" "both")
  local -a values=(agents claude both)

  while true; do
    printf '\033[H'
    printf 'Install into (Enter: confirm, q: cancel)\033[K\n\033[K\n'
    for i in "${!options[@]}"; do
      prefix='  '
      mark='( )'
      if ((i == choice)); then
        prefix=$'\033[36m>\033[0m '
        mark='(o)'
      fi
      printf '%s%s %s\033[K\n' "$prefix" "$mark" "${options[$i]}"
    done
    printf '\033[J'

    read_key
    case "$KEY" in
      up)
        if ((choice > 0)); then
          choice=$((choice - 1))
        fi
        ;;
      down)
        if ((choice < ${#options[@]} - 1)); then
          choice=$((choice + 1))
        fi
        ;;
      enter)
        target_arg="${values[$choice]}"
        return 0
        ;;
      quit) cancel ;;
    esac
  done
}

if ((all)); then
  for i in "${!names[@]}"; do
    if in_group "" "$i"; then
      selected[i]=1
    fi
  done
  prune=0
else
  prune=1
fi

if ((interactive && (!all || ${#target_arg} == 0))); then
  init_terminal
  if ((!all)); then
    select_skills
  fi
  if [[ -z "$target_arg" ]]; then
    choose_target
  fi
  restore_terminal
fi

if [[ -z "$target_arg" ]]; then
  target_arg=agents
fi

declare -a dirs=()
case "$target_arg" in
  agents) dirs=("$(dir_for agents)") ;;
  claude) dirs=("$(dir_for claude)") ;;
  both) dirs=("$(dir_for agents)" "$(dir_for claude)") ;;
esac

# --- Installation ----------------------------------------------------------

# Fills removals with "name:reason" for managed skills that are stale (no
# longer in this checkout) or, when pruning, deselected.
collect_removals() {
  local path name idx
  removals=()
  [[ -d "$1" ]] || return 0

  while IFS= read -r -d '' path; do
    name="$(basename "$path")"
    if [[ "$name" == .* || -n "${protected[$name]:-}" ]] || ! is_managed "$1" "$name"; then
      continue
    fi

    idx="${index_of[$name]:-}"
    if [[ -z "$idx" ]] || [[ -L "$path" && ! -e "$path" ]]; then
      removals+=("$name:stale")
    elif ((prune && !selected[idx])); then
      removals+=("$name:deselected")
    fi
  done < <(find "$1" -mindepth 1 -maxdepth 1 \( -type l -o -type d \) -print0)
}

remove_managed() {
  rm -rf -- "$1/$2"
  manifest_remove "$1" "$2"
}

install_skill() {
  local dir="$1" i="$2"
  local name="${names[$i]}" path="$1/${names[$i]}"

  if [[ -n "${protected[$name]:-}" ]]; then
    echo "  left $name alone: managed by npx (listed in a skills lock file)"
    return 2
  fi

  if [[ -e "$path" || -L "$path" ]]; then
    if ! is_managed "$dir" "$name"; then
      echo "  skipped $name: $path exists and was not installed by this script; remove it to install" >&2
      return 1
    fi
    remove_managed "$dir" "$name"
  fi

  mkdir -p "$dir"
  if ((copy)); then
    cp -R "${srcs[$i]}" "$path"
    manifest_add "$dir" "$name"
    printf '  copied %s\n' "$name"
  else
    ln -s "${srcs[$i]}" "$path"
    printf '  linked %s\n' "$name"
  fi
}

declare -a removals=()
has_deselected=0
for dir in "${dirs[@]}"; do
  collect_removals "$dir"
  for entry in "${removals[@]}"; do
    if [[ "${entry#*:}" == deselected ]]; then
      has_deselected=1
      printf 'Will remove %s from %s (deselected)\n' "${entry%%:*}" "${dir#"$PROJECT"/}"
    fi
  done
done

if ((has_deselected && interactive)); then
  read -rp "Remove the deselected skills listed above? [y/N] " answer || answer=n
  if [[ ! "$answer" =~ ^[Yy] ]]; then
    prune=0
  fi
fi

skipped=0
installed_count=0
for dir in "${dirs[@]}"; do
  printf '\n%s:\n' "${dir#"$PROJECT"/}"

  collect_removals "$dir"
  for entry in "${removals[@]}"; do
    remove_managed "$dir" "${entry%%:*}"
    printf '  removed %s (%s)\n' "${entry%%:*}" "${entry#*:}"
  done

  for i in "${!names[@]}"; do
    ((selected[i])) || continue
    install_status=0
    install_skill "$dir" "$i" || install_status=$?
    case "$install_status" in
      0) installed_count=$((installed_count + 1)) ;;
      1) skipped=$((skipped + 1)) ;;
    esac
  done
done

if ((!copy && installed_count > 0)); then
  declare -a unignored=()
  for dir in "${dirs[@]}"; do
    if ! git -C "$PROJECT" check-ignore -q -- "${dir#"$PROJECT"/}" 2>/dev/null; then
      unignored+=("${dir#"$PROJECT"/}")
    fi
  done

  if ((${#unignored[@]} > 0)); then
    printf '\nThe links are absolute paths into %s and break for anyone else.\n' "$REPO"
    printf 'Consider adding to .gitignore: %s\n' "${unignored[*]}"
  fi
fi

((skipped == 0)) || exit 1
