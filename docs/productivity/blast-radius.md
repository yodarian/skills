## What it does

`blast-radius` checks what an agent-made change could break beyond the visible
diff. It classifies merge danger as a one-way or two-way door, estimates the
affected surface, and asks for executable evidence for the fact that makes the
change safe.

It is deliberately broader than a pull request review. Use it for local
ticket changes, refactors, configuration edits, migrations, and generated
changes before they ship.

## When to reach for it

Invoke it explicitly after an agent has made a change and you want to know
what else could be affected. Give it the fixed point, ticket or specification,
and any relevant verification commands.

Use `code-review` for correctness against the specification and repository
standards. Use `blast-radius` for consequences beyond the changed files and
for evidence that the change is safe to ship.

## Merge danger and blast radius

A two-way door is easy to roll back or change. A one-way door involves
destructive data changes, public contracts, migrations, external effects, or
other costly recovery.

Blast radius ranges from narrow through contained and wide to systemic. The
classification follows the surfaces the change can affect, not the number of
lines in the diff.

## Evidence

The skill looks for a safety fact and grades evidence from a claim, to a code
location, to a traced path, to executed real code, and finally to behavior
observed in the running application. Meaningful risks should reach executable
proof when possible.

## Common questions

**Is this only for pull requests?**

No. It reviews any completed change that needs a merge-danger or blast-radius
assessment.

**Does it list every caller?**

No. Callers are only one surface. The skill also checks persistence, wire
formats, configuration, lifecycle, external services, jobs, operations, and
tests.

**What if the safety fact cannot be proved?**

It marks the fact unproven and identifies the cheapest evidence still needed.
It does not turn an assumption into a clean verdict.

## It's working if

- The change is pinned to a fixed point and explicit scope.
- Door type and blast-radius category have concrete reasons.
- Affected surfaces are checked or marked not applicable.
- The key safety fact has executable evidence when practical.
- Risks and cleared concerns are reported separately.
- The next shipping check is cheap and specific.

## Where it fits

This is a user-invoked productivity review skill. Use it after
implementation and alongside `code-review`; `code-review` checks the change
against its specification, while `blast-radius` checks what the change could
affect beyond that specification.
