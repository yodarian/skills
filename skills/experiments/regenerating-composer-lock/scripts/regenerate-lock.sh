#!/usr/bin/env bash
# Rebuilds composer.lock as: base lock + partial update of the packages this branch changed in composer.json.
# Usage: regenerate-lock.sh [base-ref]   (default: origin/develop)
# Env:   INFRA_DIR  path to the infrastructure checkout (default: <repo>/../infrastructure)
set -euo pipefail

root="$(git rev-parse --show-toplevel)"
cd "$root"

base_ref="${1:-origin/develop}"
composer_sh="${INFRA_DIR:-$root/../infrastructure}/environments/dev/scripts/composer.sh"

[[ -x "$composer_sh" ]] || { echo "Error: composer.sh not found at $composer_sh (set INFRA_DIR)" >&2; exit 1; }
[[ -S "${SSH_AUTH_SOCK-}" ]] || { echo "Error: SSH_AUTH_SOCK is not a socket; start ssh-agent and add your keys." >&2; exit 1; }

if git ls-files --unmerged -- composer.json | grep -q .; then
    echo "Error: composer.json is still conflicted; resolve it first." >&2
    exit 1
fi

base="$(git merge-base HEAD "$base_ref")"
echo "Base: $base_ref @ $(git --no-pager log --oneline -1 "$base")"

packages="$(git show "$base:composer.json" | python3 -c '
import json, sys
def reqs(d):
    r = {}
    for key in ("require", "require-dev"):
        r.update(d.get(key, {}))
    return {k: v for k, v in r.items() if "/" in k}  # skip php, ext-*, lib-*
old = reqs(json.load(sys.stdin))
new = reqs(json.load(open("composer.json")))
print(" ".join(sorted(k for k in old.keys() | new.keys() if old.get(k) != new.get(k))))
')"

git checkout "$base" -- composer.lock
echo "composer.lock reset to base."

if [[ -n "$packages" ]]; then
    echo "Changed packages: $packages"
    args="update $packages --with-dependencies --no-interaction"
else
    echo "No package requirements changed; refreshing content-hash only."
    args="update --lock --no-interaction"
fi

# composer.sh runs `docker run -it`; `script` provides the pseudo-TTY it needs when called without a terminal.
script -qefc "$(printf '%q' "$composer_sh") titan $args" /dev/null </dev/null

echo
echo "Packages changed in composer.lock vs base:"
git --no-pager diff "$base" -- composer.lock | grep -E '^[+-] {12}"(name|version)"' || echo "(none)"
