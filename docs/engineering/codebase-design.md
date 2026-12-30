## What it does

`codebase-design` helps shape deep modules: substantial behavior behind a
small interface at a deliberate seam. It gives design and testing a shared
vocabulary for modules, interfaces, implementations, adapters, depth,
leverage, and locality.

Its defining constraint is that tests and callers should cross the same public
interface. A test that needs private methods or implementation-specific call
order is a signal to reconsider the module shape.

## When to reach for it

The agent may invoke it automatically when designing a module, improving
testability, choosing a dependency seam, or reviewing whether an abstraction
has earned its place.

Use `test-driven-development` after the seam is clear and the behavior needs
to be implemented or changed. Use `codebase-design` when the question is
where the seam belongs or what the interface should expose.

## Deep modules and seams

A deep module has a small interface and a behavior-rich implementation. A
seam is real when implementations vary or need controlled testing. Dependency
injection keeps that variation outside callers while keeping policy inside the
module.

For a cluster of shallow modules, use the
[deepening reference](../../skills/engineering/codebase-design/DEEPENING.md)
to classify dependencies, earn seams, and replace tests that reach past the
new interface. When several interfaces are plausible, use the
[design-it-twice reference](../../skills/engineering/codebase-design/DESIGN-IT-TWICE.md)
to compare independent alternatives before choosing one.

## Common questions

**Should every class have an interface?**

No. Introduce a seam when behavior varies or a dependency needs controlled
testing. An imagined future adapter is not enough.

**Does depth mean more implementation lines?**

No. Depth is leverage at the interface, not a ratio of implementation lines to
interface lines.

**Where should tests enter?**

Through the same public interface used by callers. Private methods and
implementation-specific interactions are not the module's contract.

## It's working if

- The module, interface, implementation, and seam are named.
- The interface hides meaningful behavior instead of forwarding calls.
- Real variation or test control justifies each seam.
- Dependencies enter through explicit interfaces where they vary.
- Tests can verify behavior without reaching into implementation details.

## Where it fits

This is a reusable model-invoked engineering discipline. It supports
`test-driven-development`, `code-review`, and the numbered implementation
workflow by making interfaces and test seams explicit before code changes.
