## What it does

`writing-for-agents` is Matt Pocock's reference for writing any document an
agent consumes: a skill, an `AGENTS.md` or `CLAUDE.md`, or a doc reached by a
pointer. It covers context pointers, the context and cognitive loads, the
information hierarchy, completion criteria, when to split, leading words, and
pruning. For skills, `SKILL-MECHANICS.md` adds frontmatter, invocation choice,
and router skills.

## When to reach for it

The agent invokes this model-invoked skill when creating or editing a skill,
`AGENTS.md`, or `CLAUDE.md`. Reach for it by hand when a document is bloated,
ambiguous, or stale.

Use `skill-authoring` as well when changing a skill in this repository. It adds
this repository's packaging, credits, README, and docs-page rules.

## Common questions

**Does this replace repository instructions?**

No. It improves how they are written. Repository contracts stay in
`AGENTS.md`, and skill packaging rules stay in `skill-authoring`.

**Why is the text unchanged from upstream?**

The skill is kept as published, with only the credits frontmatter added. See
its `CREDITS.md`.

## It's working if

- The document has one clear job and audience.
- Pointers state what they reach and which branches trigger them.
- Steps end on checkable completion criteria.
- Branch-specific reference is disclosed rather than mixed into every path.
- Each rule lives in one place.

## Where it fits

A reusable writing discipline. It supports `skill-authoring` and applies on its
own to repository instructions and other durable agent context.
