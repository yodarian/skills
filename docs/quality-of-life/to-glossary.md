## What it does

`to-glossary` takes domain terms that came up in a conversation (or in a text
or file you name) and turns them into reviewed entries in the project's
`GLOSSARY.md`.

It proposes first. Nothing is written until you approve specific entries.

## When to reach for it

Invoke it when a discussion produced vocabulary worth keeping: a term was
defined, corrected, or argued about, or two people meant different things by
the same word. It is the quick way to capture language without running a full
interview.

You can name the source (a file, a spec, an earlier session) or the exact
terms you want captured.

## How it classifies terms

Each candidate is compared with the existing glossary:

- **New**: added as an entry.
- **Refinement**: the existing entry is updated.
- **Synonym**: recorded under the canonical term.
- **Conflict**: you choose which meaning stands.

Implementation names, generic words, and unresolved speculation are left out.

## Common questions

**Where does the glossary live?**

By default at `<project-root>/GLOSSARY.md`, following the
`domain-modeling` rules. An established project layout takes precedence.

**Does it overlap with `domain-modeling`?**

`domain-modeling` sharpens terms while work is being shaped. `to-glossary` is
the on-demand capture step: you call it after the fact, and it reuses the
`domain-modeling` entry format.

**Does it record decisions as ADRs?**

Not on its own. It mentions when a decision looks ADR-worthy and leaves it to
`domain-modeling`.

**Does it commit?**

No. It suggests a Conventional Commit message.

## It's working if

- Every proposed term traces to the source.
- Existing terms are refined, not duplicated.
- Conflicts are resolved by you, not silently overwritten.
- Only approved entries are written.
- Each term is defined exactly once afterwards.

## Where it fits

It sits outside the numbered workflow as a support skill. Use it at any point
where language needs to be captured, for example after
`workflow-01-shared-understanding-with-docs` or an `architecture-review`.
