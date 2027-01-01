Skills are organized into bucket folders under `skills/`:

- `engineering/`: daily workflow tools
- `quality-of-life/`: non workflow tools
- `productivity/`: general productivity tools
- `experiments/`: exploratory skills, not promoted

Use [skill-authoring](./skills/productivity/skill-authoring/SKILL.md) whenever
you add, rename, or materially change a skill. This file is the repository
contract; the skill contains the complete authoring procedure and verification
checklist.

Every skill in `engineering/`, `quality-of-life/`, or `productivity/` (the
**promoted** buckets) must have a reference in the top-level `README.md`.

Skills in `experiments/` are not promoted. They get no docs page under
`docs/`, and no entry in the top-level `README.md`. When a skill graduates to a promoted bucket, move it and add the
docs page and README entries then.

These skills are distributed as ordinary folders. For a target repository,
keep a separate checkout of this repository, then copy the skill folders the
target repository needs into its `.github/skills/` directory:

```bash
git clone git@github.com:yodarian/skills.git /path/to/human-in-the-loop-skills
mkdir -p /path/to/project/.github/skills
cp -R /path/to/human-in-the-loop-skills/skills/<skill-name> /path/to/project/.github/skills/
```

To link skills into a project, run `scripts/install-skills.sh` from that
project's root (`--help` lists the options). It shows an interactive list of
every skill (Select All first, buckets selectable as a group), then asks for
`.agents/skills`, `.claude/skills`, or both. Skills in `experiments/` are
never selected by Select All or `--all`. Installed skills start checked, stale
links are removed, and skills listed in the project's `skills-lock.json`
(installed by npx) are never touched. Selected skills are symlinked by
default, or copied with `--copy`. Re-run it in each project after adding,
removing, or renaming a skill.

Each skill entry in the top-level `README.md` must link the skill name to its
`SKILL.md`.

Bucket folders have no `README.md`. The top-level `README.md` is the only
index: it lists every promoted skill with a one-line description and groups
entries by bucket into **User-invoked** and **Model-invoked**.

Skills in the promoted buckets also have a human-facing docs page at
`docs/<bucket>/<skill-name>.md` (the docs tree mirrors the bucket folders
under `skills/`). The docs path is repository organization only. When you add,
rename, or change the behavior of a skill in a promoted bucket, create or
re-sync its docs page following
[docs/agents/writing-docs.md](./docs/agents/writing-docs.md). A finished page
carries four sections: **What it does**, **When to reach for it**, **Common
questions**, and **It's working if**. `writing-docs.md` holds the template,
the section order, and where to hunt for the questions.

Every `SKILL.md` is either user-invoked (`disable-model-invocation: true` plus `policy.allow_implicit_invocation: false` in `agents/openai.yaml`, reachable only by the human) or model-invoked (model- or user-reachable). See [docs/agents/invocation.md](./docs/agents/invocation.md).

No em-dashes anywhere in this repo's prose (`SKILL.md` files, docs, `README.md`, `CHANGELOG.md`, ADRs, changesets, code comments). Where a sentence reaches for one, rewrite it instead with a comma, colon, period, parentheses, or a conjunction, whichever the sentence actually wants; never do a blind character substitution.

Every skill that dispatches a subagent says to start it with a fresh context window. Some harnesses (Codex, for one) fork the parent conversation by default, and a fork inherits the parent's context, which is what the subagent was meant to escape.

## Keep what-now current

[what-now](./skills/productivity/what-now/SKILL.md) is the map of this
repository's skills and the Workflow. Update its `SKILL.md` (and
`PHASE-BOUNDARIES.md` when the context moves change) whenever you add,
rename, remove, move, or change the purpose or workflow position of a
promoted skill. Do the same in its docs page when the description changes.

## Markdown formatting

Tables stay aligned through `scripts/format-markdown-tables.py`, which touches
only tables. After writing or editing a Markdown file, run
`scripts/format-markdown-tables.py <file>`; `--check` fails instead of
rewriting. `.tableignore` lists path prefixes for skills kept as published
upstream; add a skill to it when you adopt its upstream text verbatim. Run
`scripts/check-frontmatter.sh` after changing any `SKILL.md`.

## Commit message suggestions

After completing a change, suggest one Conventional Commit message unless the
developer asks for a different format or asks you to commit.

Use:

```text
<type>(<optional-scope>): <short imperative caption>

<one or two sentences summarizing the meaningful changes>
```

Describe the complete current change, not individual tool calls. Do not commit
automatically.

## Agent skills

### Triage labels

Canonical names, unchanged. See `docs/agents/triage-labels.md`.
