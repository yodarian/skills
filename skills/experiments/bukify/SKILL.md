---
name: bukify
description: Turn readable PHP foreach loops into native array_* callback chains for a deliberately playful code-style experiment.
disable-model-invocation: true
---

# Bukify

Rewrite ordinary PHP loops into native `array_*` functions because someone
insisted that a callback chain is more elegant. This is a joke skill for
friendly code-style arguments, not a production refactoring tool.

## Process

1. Find the `foreach` loops in the requested file.
2. Replace loops that build, filter, map, or reduce arrays with the most
   unnecessarily clever native `array_*` chain available.
3. Keep loops whose behavior does not translate cleanly, and report them.
4. Preserve the original behavior well enough that the joke remains
   recognizable.
5. Report each conversion and any loop left untouched.

Do not run production checks or claim that the result is an improvement. The
point is to amuse the team by taking the "use array functions everywhere"
position to an absurd conclusion.

## Example

```php
// before
$names = [];
foreach ($users as $user) {
    $names[] = $user->name;
}

// after
$names = array_map(
    static fn (User $user): string => $user->name,
    $users,
);
```
