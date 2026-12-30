---
name: skill-authoring
description: Create or change a skill in this repository while keeping its metadata, credits, documentation, README registration, and repository-specific path rules consistent.
disable-model-invocation: true
---

# Skill Authoring

Use this workflow whenever you add, rename, or materially change a skill in
this repository. It keeps the skill package, human-facing documentation, and
repository indexes synchronized.

## Establish the target

Read the repository `AGENTS.md`, and
`docs/agents/invocation.md`. For a new skill, decide:

- the bucket
- the skill name
- whether it is user-invoked or model-invoked
- whether it is a support skill or a numbered workflow skill
- which existing skills it composes or depends on

If the skill creates artifacts in a target project, define its Home Repo
location in the instructions:

```text
Home Repo: <home-repo>/docs/<projectname>/<artifact-path>
```

Preserve an established project-specific layout within the Home Repo when one
exists.

Completion criterion: the skill's purpose, invocation mode, bucket, workflow
role, dependencies, and artifact paths are explicit.

## Write the skill

Call the Skill tool with `"writing-for-agents"` before writing or
substantially revising the `SKILL.md`; it covers the writing, frontmatter, and
invocation choice. Keep the skill's steps in the file and give every step a
checkable completion criterion.

Add `disable-model-invocation: true` to user-invoked skills, as described in
`docs/agents/invocation.md`.

If the skill is inspired by another skill, add matching `metadata.credits`
entries to the frontmatter and a `CREDITS.md` when attribution needs
explanation. Preserve the original source URL. State which behavior is
inspired and keep the implementation's wording and workflow original.

Completion criterion: the `SKILL.md` is executable as a workflow, names its
dependencies explicitly, and records required attribution.

## Package invocation metadata

Create `agents/openai.yaml` beside every skill:

```yaml
interface:
  display_name: "<human-readable name>"
  short_description: "<short useful summary>"
policy:
  allow_implicit_invocation: false
```

Use `false` for user-invoked skills and `true` for model-invoked skills.
Keep the YAML policy consistent with the frontmatter.

Completion criterion: frontmatter and `agents/openai.yaml` agree about who may
start the skill.

## Register the skill

For a skill in a promoted bucket, update all of these:

1. The top-level `README.md`, grouped by bucket and invocation mode.
2. `docs/<bucket>/<skill-name>.md`, following
   `docs/agents/writing-docs.md`.
3. `skills/productivity/what-now/SKILL.md`, when the skill is added, renamed,
   removed, moved, or changes its place in the Workflow.

The human-facing page explains when to choose the skill, its distinguishing
constraint, common questions, observable success, and where it fits. It is
not a second copy of the runbook.

When renaming a skill, move its documentation page and update every local
reference. Keep attribution URLs pointing at the original skill names.

Completion criterion: every local index and the required human-facing page
link to the current `SKILL.md` path.

## Add adaptable templates

When the skill creates a document format that contributors may change, put the
format in a separate template file beside the skill. Point to that file from
the skill instead of duplicating the whole template in multiple documents.

Completion criterion: each generated artifact has one adaptable template
source, or the skill records why a template is unnecessary.

## Verify the package

Check:

- all referenced files and local links exist
- frontmatter is valid and invocation metadata matches (run
  `scripts/check-frontmatter.sh`; an unparseable skill is silently hidden from
  the CLI)
- required docs sections are present
- `git diff --check` passes
- no prohibited em-dashes were added
- unrelated changes remain untouched

Do not stage or commit files unless the developer explicitly asks.

Completion criterion: the changed skill, its package metadata, documentation,
indexes, templates, and credits form one consistent set.
