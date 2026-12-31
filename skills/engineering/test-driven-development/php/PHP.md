# PHP

PHP and PHPUnit specifics for the loop in [../SKILL.md](../SKILL.md). The loop,
seams, and anti-patterns are unchanged.

## Commands

Run tests with the commands documented in `AGENTS.md` or the project's other
instruction files, including how to run one focused test and when to run the
full suite. Run the smallest relevant static analysis or type check after a
test goes green when the repository provides one.

## Test names

Use the repository convention:

```text
test<MethodUnderTest>_GivenOrWhen_Then
```

```php
public function testCreate_WithValidData_ReturnsValidObject(): void
public function testCreate_WithMissingEmail_ThrowsValidationException(): void
public function testAccept_WhenInvitationIsExpired_ThrowsInvitationExpired(): void
```

The method under test comes first. The `GivenOrWhen` part identifies the
scenario. The `Then` part states the observable result.

## References

- [tests.md](./tests.md): PHPUnit versions of the good and bad test examples.
- [mocking.md](./mocking.md): PHPUnit versions of the test double guidance.
- [examples.md](./examples.md): worked red, green, and bug-fix examples, and
  more testing guidelines.
