## What it does

This skill examines a selected class and prepares candidates for Technical
Debt Reports. It connects each candidate to concrete code evidence, the
team's template, and a bounded reason for the debt.

The skill stops at candidate selection. It does not create a report until the
user explicitly chooses which candidates should become reports.

## When to reach for it

You invoke this skill by typing its name, and the agent will not start it on
its own.

Reach for it when a class appears to contain technical debt and you need to
decide which findings are worth recording before creating formal reports.

## Prerequisites

Provide the target class or classes and the repository's current TDR template.
The source class, nearby tests, and relevant collaborators must be available
for inspection.

## Candidates before commitment

The skill separates discovery from commitment. It looks for mixed
responsibilities, coupling, duplication, unclear seams, brittle control flow,
missing tests, and related signals, then presents candidates for review.

Only the selected candidates become files. This keeps exploration reversible
and prevents a speculative finding from becoming team documentation.

## Common questions

**Does it create a TDR immediately?**

No. It first produces a candidate list and waits for the user's selection.

**Can it analyze more than one class?**

Yes, when the user identifies multiple targets. Each candidate should still
point to the class and evidence that support it.

**What happens if the template is unclear or missing?**

The template is a prerequisite. The skill should resolve which template to use
before drafting candidates.

## It's working if

- Every candidate is tied to a concrete class and code evidence.
- The debt type, impact, and proposed scope are clear.
- Candidates are mapped to the agreed template.
- The user can select candidates without asking what each one means.
- No TDR file is created before approval.

## Where it fits

This is a standalone analysis skill that precedes TDR creation. Use it after
the target class and template are known, then create only the candidates the
user approves.
