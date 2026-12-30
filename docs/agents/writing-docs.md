# Writing skill documentation

Promoted skills have a human-facing page at
`docs/<bucket>/<skill-name>.md`. The folder name follows the skill's current
bucket. A documentation page explains when a person should choose the skill;
it is not a second copy of the skill instructions.

Only `engineering`, `quality-of-life`, and `productivity` are promoted. A skill
entering one of those buckets needs a page and an entry in the top-level
`README.md`. That README is the only index: buckets have no `README.md` of
their own. Skills in `experiments` get neither a page nor an entry. A skill leaving one of them does not need a new
page, but an existing page should remain as an archived redirect or notice
when its published location must continue to resolve.

## Page structure

Do not add an H1. Use these sections in this order:

```md
## What it does

## When to reach for it

## Prerequisites

## <a skill-specific section>

## Common questions

## It's working if

## Where it fits
```

Remove optional sections that do not apply. The four sections that should
usually be present are `What it does`, `When to reach for it`, `Common
questions`, and `It's working if`.

### What it does

Explain the skill's job in one or two paragraphs. Include the constraint that
distinguishes it from the obvious alternative. State that constraint directly
instead of introducing it with a label.

### When to reach for it

State both:

- how the skill is invoked
- the situation that should trigger it

If a neighboring skill is easy to confuse with this one, explain when to
choose the neighbor instead.

### Prerequisites

Include this section only when the skill depends on a prepared workspace,
earlier workflow output, or repository tooling. Name the required files or
setup. Omit the section for a skill that can run without preparation.

### Skill-specific content

Use one to three short sections to explain the idea that makes the skill
useful. Prefer the skill's own vocabulary and name its central concept. Good
subjects include the artifact it produces, the decision it protects, the loop
it runs, or the failure mode it prevents.

### Common questions

Answer questions that a real reader is likely to have. Use bold questions with
the answer beneath each one. Keep the section proportional to the evidence:
do not invent a long FAQ for a skill that has no recurring questions.

### It's working if

List observable signals. Each bullet should be checkable from the user's work
or the agent trace without opening the skill implementation.

### Where it fits

Place the skill in the larger workflow. State whether it is a setup step,
workflow phase, recurring maintenance activity, or standalone tool. Mention
the one or two neighboring skills that matter and explain the relationship.

## Writing rules

- Explain the value and selection criteria, not the skill's full procedure.
- Keep each concept in one authoritative place.
- Use the repository's established terms consistently.
- Put choices and multi-way branches in lists or tables.
- Keep the page short enough to scan in one sitting.
- Do not add installation commands to a skill page.
- Keep examples and links current when a skill is renamed or moved.

## Completion checklist

A promoted skill's documentation is complete when:

- the page is at `docs/<bucket>/<skill-name>.md`
- the skill has an entry in the top-level `README.md` and no bucket README exists
- the page has no stale copy at an old bucket or skill path
- the defining constraint is present in `What it does`
- invocation mode and trigger are present in `When to reach for it`
- prerequisites are documented when they exist
- the central concept is named in the middle section
- observable success signals are present
- the role and neighboring skills are explained in `Where it fits`
- sections appear in the required order
- every local link resolves
