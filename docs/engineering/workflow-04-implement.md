## What it does

`workflow-04-implement` implements approved tickets one at a time. For each
ticket it coordinates test-first development, focused verification, code
review, and a Conventional Commit suggestion.

Its defining constraint is ticket isolation: the agent finishes and reviews
one approved ticket before selecting the next one.

## When to reach for it

Invoke it after `workflow-03-to-tickets` has produced approved local tickets.
It selects the first ticket whose blockers are complete.

The workflow uses `test-driven-development` before behavior changes and
`code-review` before closing each ticket.

## Prerequisites

The Home Repo ticket directory, source specification, project instructions,
glossary, ADRs, and repository test commands should be available.

## One ticket at a time

The selected ticket's acceptance criteria and review question define the
scope. Neighboring improvements become follow-up work rather than silent scope
expansion.

After implementation, focused verification and review must pass before the
next ticket is selected.

## Common questions

**Does it implement every ticket automatically?**

No. It stops after one ticket and waits for the developer before starting the
next.

**Does it commit automatically?**

No. It suggests a Conventional Commit message and leaves committing to the
developer.

**What happens for documentation-only tickets?**

The workflow uses focused validation instead of TDD and records why a behavior
test does not apply.

## It's working if

- Exactly one ticket is active.
- Behavior changes use the red-green-refactor loop.
- Focused tests and relevant static analysis pass.
- The ticket diff is reviewed against both spec and standards.
- The commit suggestion describes only the completed ticket.

## Where it fits

This is workflow step 04, after shared understanding, specification, and
ticket breakdown. It hands each reviewed ticket to the developer for
commitment before proceeding to the next ticket.
