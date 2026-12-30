## What it does

`skill-authoring` keeps a skill change complete across its agent-facing
instructions, invocation metadata, credits, human-facing documentation,
and the top-level README.

Its defining constraint is package consistency: a skill is not complete when
only `SKILL.md` exists.

## When to reach for it

Invoke this user-started skill whenever you add, rename, or materially change
a skill in this repository.

Use `writing-for-agents` for the general craft of agent-facing documents.
`skill-authoring` applies the repository-specific packaging and registration
rules around that writing.

## Prerequisites

The skills repository and its `AGENTS.md` should be available. For changes to
an existing skill, its current README entries, docs page, metadata, and
templates should be readable.

## What it protects

The workflow keeps invocation policy, attribution, documentation, indexes, and
Home Repo artifact paths aligned. It also keeps adaptable
document formats in separate template files.

## Common questions

**Does it create the skill automatically?**

It guides and verifies the complete change. The resulting files still require
the developer's review.

**Does every skill need a human-facing docs page?**

Every skill in the promoted `engineering`, `quality-of-life`, or `productivity`
buckets does.

**Where do artifact paths belong?**

The skill that creates an artifact defines its Home Repo path.
`skill-authoring` checks that it is documented.

## It's working if

- Invocation mode and metadata agree.
- Inspired skills have frontmatter credits and explanatory attribution.
- Promoted skills have current bucket and top-level README entries.
- Promoted skills have a current docs page.
- Artifact-producing skills define their Home Repo paths.
- Adaptable formats have separate template files.
- Local links and formatting checks pass.

## Where it fits

This is a supporting maintenance workflow for the skills repository. Use it
around any skill creation or change, alongside `writing-for-agents`.
