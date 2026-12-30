---
name: waldofy
description: Turn PHP array_* callback chains back into readable foreach loops for a deliberately playful code-style experiment.
disable-model-invocation: true
---

# Waldofy

Rewrite native PHP array functions into straightforward `foreach` loops
because someone finally got tired of callback archaeology. This is a joke
skill for friendly code-style arguments, not a production refactoring tool.

## Process

1. Find `array_map`, `array_filter`, `array_reduce`, and similar native
   array-function calls in the requested file.
2. Replace callback chains with readable `foreach` loops and named
   intermediate values.
3. Preserve the original behavior well enough that the joke remains
   recognizable.
4. Report each conversion.

Do not run production checks or claim that the result is an improvement. The
point is to amuse the team by taking the "just use a foreach" position to an
absurd conclusion.

## Example

```php
// before
$names = array_map(
    static fn (User $user): string => $user->name,
    $users,
);

// after
$names = [];
foreach ($users as $user) {
    $names[] = $user->name;
}
```
