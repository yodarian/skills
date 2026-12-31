## What it does

Domain modeling actively builds and sharpens a project's domain model, as in
Matt Pocock's upstream skill. It challenges terms against the glossary, qualifies
generic nouns, stress-tests relationships with edge-case scenarios,
cross-checks what you say against the code, and writes the glossary and
decisions down the moment they crystallise.

The defining constraint is selective persistence: the glossary holds language
only, and an ADR is reserved for a decision that is hard to reverse,
surprising without context, and the result of a real trade-off.

## When to reach for it

Type `domain-modeling`, or the agent reaches for it when you discuss codebase
terminology, edit a `GLOSSARY.md`, or record an ADR. Merely reading the
glossary for vocabulary does not need it.

## Where files live

- Glossary: `<project-root>/GLOSSARY.md`, where `<project-root>` is the target
  project checkout, not the Home Repo. A `GLOSSARY-MAP.md` at the project root
  marks a multi-context project.
- ADRs: `<home-repo>/docs/<projectname>/adr/`. This is a deliberate difference
  from upstream, which keeps `docs/adr/` in the project.

Entry shapes are in the co-located `GLOSSARY-FORMAT.md` and `ADR-FORMAT.md`.

## Common questions

**Does this skill rewrite the whole glossary?**

No. It updates the glossary inline, one resolved term at a time.

**Does every design choice deserve an ADR?**

No. If any of the three criteria is missing, skip the ADR. A changed decision
gets a new ADR, and the old one is deleted.

## It's working if

- Conflicts with the glossary are called out as they appear.
- Generic nouns are qualified by the concept that owns them.
- Contradictions between your words and the code are surfaced.
- The glossary contains language rather than implementation details.
- ADRs record only meaningful, durable trade-offs.

## Where it fits

A supporting skill. `workflow-01-shared-understanding-with-docs` runs it on the
saved intent, and it is useful in any design work that changes the model.
