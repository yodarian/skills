# Automating Tool-Marked Test Rules

This is a proposal for a separate tooling task. Until a repository implements these checks, review the rules manually.

## Recommended approach: PHPStan custom rules

Use PHPStan custom rules for diagnostics rather than PHP-CS-Fixer custom fixers. These checks enforce project conventions, and automatic rewrites could change test intent or public test names. Register the rules only for the test directories, give each diagnostic a stable identifier matching its skill rule ID, and make violations fail the normal static-analysis command.

| Skill rule | Suggested PHPStan check                                                                                                                                              |
| ---------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| DBL-01     | Inspect resolved `PhpParser\Node\Name` references in tests. Report references to `Mockery` and `ProphecyTrait`, including aliased imports and fully qualified names. |
| DPR-01     | Inspect test methods' docblocks for `@dataProvider` and report each use. PHPUnit `DataProvider` attributes remain allowed.                                           |
| NAM-03     | Inspect named test classes in test directories and report class names that do not end in `Test`.                                                                     |

Implement each check as a `PHPStan\Rules\Rule` for the narrowest relevant PHP-Parser node. Use `Scope` to resolve names so aliases do not bypass DBL-01; constrain the naming check to test files so production classes are unaffected. For DPR-01, inspect the method docblock rather than raw file text to avoid matching examples in comments or strings.

Register the custom rule classes in the project's PHPStan configuration under `services`, tagged `phpstan.rules.rule`. Keep the rule IDs and diagnostic identifiers aligned so findings map directly back to the skill's rule table.

## Completion criteria

- Each rule has a focused test covering a violation and an allowed case.
- Aliased and fully qualified forbidden test-double references are detected.
- Allowed PHPUnit data-provider attributes pass.
- Production classes outside test directories are not checked by NAM-03.
- A normal configured PHPStan run on the test suite reports violations with their corresponding rule IDs.
