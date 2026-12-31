## What it does

`test-driven-development` drives behavior changes through a red-green loop.
It agrees the public seams with you before any test is written, then works in
vertical slices: one failing test, the smallest implementation that passes,
and repeat. Refactoring is left to the review stage.

## When to reach for it

The agent may invoke it automatically before a behavior change. Use it when
implementing a ticket, fixing a bug, or wanting tests written first.

## The loop

Every cycle has one seam, one test, and one minimal implementation. No test is
written at a seam you have not confirmed. Writing all tests first and then all
code is treated as an anti-pattern, because the tests then verify imagined
behavior.

The skill's [test quality reference](../../skills/engineering/test-driven-development/tests.md)
covers public-seam tests and tautological expectations. Its
[mocking reference](../../skills/engineering/test-driven-development/mocking.md)
covers when to mock and how to design for it.

## PHP

The core skill is stack-neutral. For PHP projects it points to a separate
[PHP section](../../skills/engineering/test-driven-development/php/PHP.md):
the `test<MethodUnderTest>_GivenOrWhen_Then` naming convention, PHPUnit
versions of the test and mocking examples, and worked examples for red, green,
and bug fixes. Test commands come from your `AGENTS.md` or other project
instructions.

## Common questions

**Does the agent refactor during the loop?**

No. Refactoring belongs to the review stage, see `code-review`.

**Does TDD apply to documentation or static configuration?**

No. Use focused repository validation and state why behavior tests do not
apply.

**Should tests mock every dependency?**

No. Mock only at system boundaries, and never your own classes.

## It's working if

- The seams were confirmed with you before the first test.
- Each test fails before its implementation exists.
- Tests are written one at a time, each followed by its implementation.
- Tests observe public behavior rather than implementation details.
- Bug fixes have a failing reproduction before the fix.

## Where it fits

This is a reusable model-invoked discipline used by `workflow-04-implement`.
It can also guide independent behavior changes.
