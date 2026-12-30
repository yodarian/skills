---
name: fixing-phpstan-errors
description: Fix PHPStan errors. Use when the user asks to fix, clean up or silence phpstan findings on a branch or file.
---

# Fixing PHPStan Errors

The loop: run PHPStan → fix every reported error → run again, until the run is **clean** (no errors reported).

## Run

Find how the project runs PHPStan — a `composer.json` script, a `Makefile` target, or `vendor/bin/phpstan` (inside the project's Docker container if PHP runs there). Use the JSON output:

```bash
vendor/bin/phpstan analyse --no-progress --error-format=json
```

Each message carries `file`, `line`, `identifier` and `ignorable` — the last two decide how a TODO spot is handled.

## Steps

1. Run PHPStan and list every error, grouped by file.
2. Fix each error in the code itself, following the rules below. The baseline and `ignoreErrors` in the config stay untouched unless the user explicitly asks for it.
3. Run PHPStan again. Fixes cascade (a new `@throws` tag pulls the same tag into callers and tests), so repeat until clean.
4. Run the project's code-style fixer on the changed files and the tests of every touched class. Done when PHPStan is clean, the fixer reports nothing, and the tests are green.
5. Report every change that goes beyond types/annotations (changed behaviour, new exceptions) to the user.

## Rules

### TODOs are the user's work

A `TODO` marks work the user has planned for later — it stays unimplemented, and the code under it stays as it is. Make PHPStan accept the spot with one of these, in this order:

1. **`@phpstan-ignore-next-line`** on the line directly above the reported line (or `// @phpstan-ignore <identifier>` on the reported line itself).
2. **Replace `TODO` with `FIXME`** where the finding is about the TODO comment itself.
3. **Non-ignorable errors** (`"ignorable": false`, e.g. `return.missing` on an empty method with a return type) cannot be silenced by any comment. Keep the TODO comment and add `throw new \BadMethodCallException('<method>() is not implemented yet.');` as the body — a PHP core (SPL) exception, available in every project. If the project's PHPStan config treats it as a checked exception, add the matching `@throws` tag.

An unfinished `void` method with only a comment is already valid — leave it.

### Checked exceptions

If `exceptions.check.missingCheckedExceptionInThrows` is enabled, add the precise exception to the method's `@throws` PHPDoc (with a `use` import), including in test methods. Which exceptions count as unchecked is listed under `exceptions.uncheckedExceptionClasses` in the config.

### Types

- Type parameters natively; describe array contents in PHPDoc (`@param array<string, mixed>`, `@return array<string, mixed>`).
- Nullable return values (`X|null`): handle the `null` case explicitly instead of casting it away.
- An object PHPStan only knows by its interface: inject the concrete class where the code relies on its specific methods; otherwise narrow with an inline `/** @var ConcreteClass $x */`.
- PHPUnit: `->with()` and `expects()` exist only on mocks — use `createMock()` there, `createStub()` everywhere else.
