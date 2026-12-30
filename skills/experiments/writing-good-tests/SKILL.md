---
name: writing-good-tests
description: Write new PHPUnit tests, extend existing ones, or review them against the team's test rules.
disable-model-invocation: true
---

# Writing Good Tests

## Rules

Apply every relevant rule below. Each rule has an ID, severity, and check method.

### Coverage

| ID     | Rule                                                                                                                                            | Severity | Check    |
| ------ | ----------------------------------------------------------------------------------------------------------------------------------------------- | -------- | -------- |
| COV-01 | Every public behavior of the class under test has a test.                                                                                       | HIGH     | judgment |
| COV-02 | Every error and exception path has a test.                                                                                                      | HIGH     | judgment |
| COV-03 | Every external boundary (database, routing, serialization, HTTP) is exercised by an integration test.                                           | HIGH     | judgment |
| COV-04 | A bug fix has a test that fails without the fix.                                                                                                | HIGH     | judgment |
| COV-05 | Tests exercise application behavior, not behavior provided by framework or vendor code.                                                         | MEDIUM   | judgment |
| COV-06 | Every skipped or disabled test has a documented reason and does not mask a failure; fix failing tests or remove tests for unsupported behavior. | MEDIUM   | judgment |

Trivial getters and setters without their own logic are excluded from COV-01.

### Test boundary

| ID     | Rule                                                                                                                                                                              | Severity | Check    |
| ------ | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------- | -------- |
| LAY-01 | A unit test focuses on one class or pure behavior; keep deterministic, inexpensive collaborators real and replace only dependencies whose behavior is outside the test's scope.   | MEDIUM   | judgment |
| LAY-02 | Private methods are exercised through the public API only: no direct call, reflection, or `invoke`.                                                                               | MEDIUM   | grep     |
| LAY-03 | An integration test sends real GET/POST (or console) requests; controllers are not instantiated directly.                                                                         | MEDIUM   | judgment |
| LAY-04 | An integration test stubs every external API and service; none is called for real.                                                                                                | HIGH     | judgment |
| LAY-05 | Each test uses the smallest boundary that proves the behavior: unit for isolated logic, integration for component or external-boundary behavior, and E2E for critical user flows. | MEDIUM   | judgment |

### Test doubles

| ID     | Rule                                                                                                                                                                                   | Severity | Check    |
| ------ | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------- | -------- |
| DBL-01 | Only PHPUnit test doubles: no Mockery, no `ProphecyTrait`.                                                                                                                             | MEDIUM   | grep     |
| DBL-02 | A double that verifies no interaction is a stub, not a mock.                                                                                                                           | MEDIUM   | judgment |
| DBL-03 | Mocks contain no callbacks.                                                                                                                                                            | MEDIUM   | grep     |
| DBL-04 | Doubles are created only at boundaries (database, HTTP, file system, external API, time), never for business logic or pure functions.                                                  | MEDIUM   | judgment |
| DBL-05 | Test data and doubles are defined next to the test; reusable mocks live in `tests/Mocks/`.                                                                                             | LOW      | judgment |
| DBL-06 | Prefer real implementations; use fakes or stubs for slow, nondeterministic, or side-effecting boundaries, and use interaction mocks only when the interaction is part of the contract. | MEDIUM   | judgment |

### Assertions

| ID     | Rule                                                                                                                                                   | Severity | Check    |
| ------ | ------------------------------------------------------------------------------------------------------------------------------------------------------ | -------- | -------- |
| AST-01 | Assert the outcome, not the call sequence, unless the interaction is the contract.                                                                     | MEDIUM   | judgment |
| AST-02 | Use `assertSame` for strict scalar equality or object identity; use `assertEquals` when object value equality, not instance identity, is the contract. | MEDIUM   | judgment |
| AST-03 | Use a specific assertion, not a boolean expression such as `assertTrue($x > 0)`.                                                                       | MEDIUM   | grep     |
| AST-04 | Expected values are hard-coded, never derived by repeating production logic.                                                                           | MEDIUM   | judgment |
| AST-05 | A test that expects an exception contains no further assertions.                                                                                       | LOW      | judgment |
| AST-06 | Use snapshots only when reviewing the full output is valuable; prefer focused assertions for specific behavior.                                        | MEDIUM   | judgment |

### Structure

| ID     | Rule                                                                                                                                         | Severity | Check    |
| ------ | -------------------------------------------------------------------------------------------------------------------------------------------- | -------- | -------- |
| STR-01 | Arrange, Act, and Assert are separated by blank lines.                                                                                       | LOW      | judgment |
| STR-02 | One business context per test; a name that needs "And" is split.                                                                             | MEDIUM   | judgment |
| STR-03 | Helper methods sit below the public test methods.                                                                                            | LOW      | judgment |
| STR-04 | No loops or conditions in tests or data providers.                                                                                           | MEDIUM   | grep     |
| STR-05 | Each test's scenario and expected behavior are clear from the test itself; shared setup and helpers clarify the test rather than obscure it. | MEDIUM   | judgment |

### Determinism and isolation

| ID     | Rule                                                                                            | Severity | Check    |
| ------ | ----------------------------------------------------------------------------------------------- | -------- | -------- |
| DET-01 | No `sleep()`.                                                                                   | MEDIUM   | grep     |
| DET-02 | Time is fixed by the test and restored in `tearDown()`.                                         | MEDIUM   | judgment |
| DET-03 | Random values are seeded or replaced by fixed data.                                             | MEDIUM   | grep     |
| DET-04 | System time and configuration a test changes are set in `setUp()` and restored in `tearDown()`. | MEDIUM   | judgment |
| DET-05 | Tests share no state; the result does not depend on execution order.                            | MEDIUM   | judgment |

### Data providers

| ID     | Rule                                                               | Severity | Check    |
| ------ | ------------------------------------------------------------------ | -------- | -------- |
| DPR-01 | Use `#[DataProvider('providerMethod')]`, never `@dataProvider`.    | LOW      | grep     |
| DPR-02 | From the third data set on, each data set has a short description. | LOW      | judgment |

### Naming

| ID     | Rule                                                                                        | Severity | Check    |
| ------ | ------------------------------------------------------------------------------------------- | -------- | -------- |
| NAM-01 | Method name follows `test<MethodUnderTest>_<Scenario>_<ExpectedBehavior>`.                  | LOW      | grep     |
| NAM-02 | The expected-behavior segment is specific (`ReturnsFalse`, not `Works` or `HandlesErrors`). | LOW      | judgment |
| NAM-03 | Test class name ends with `Test`.                                                           | LOW      | grep     |

Pick the workflow that matches the request.

## Review existing tests

Read-only: do not edit anything until the user selects findings.

1. **Scope.** Identify the class under test. Inspect the class, the supplied test, and every other test covering it. For a unit test, look for a relevant integration test; for an integration test, look for the unit tests.
   Done when the class, all its tests, and any missing layer are named.
2. **Coverage.** List the class's public behavior, error paths, and external boundaries; map each to the test that exercises it.
   Done when every entry has a test or a COV finding.
3. **Rule pass.** For each rule category above, one category at a time, give every rule a status: violated, ok, or n/a, backed by file and line.
   Done when every rule ID has a status.
4. **Report** in the format below.

Severity comes from the rules above. Order findings HIGH, MEDIUM, LOW and number them sequentially so the user can select by number. Report evidence-backed findings only; an unmet "ideal" with no rule behind it is not a finding.

Abbreviated example; a real report lists every rule ID:

```markdown
## Test review: `path/to/Test.php`

Scope: `path/to/Class.php`, `path/to/Test.php`, `path/to/RelatedTest.php` (unit/integration)

### Findings

1. **[HIGH] COV-02 Exception path untested** — `path/to/Class.php:31`
   - Evidence: `parse()` throws on empty input; no inspected test triggers it.
   - Suggested change: Add `testParse_GivenEmptyInput_ThrowsInvalidArgumentException`.

2. **[MEDIUM] DBL-02 Mock used as stub** — `path/to/Test.php:58`
   - Evidence: The test configures a return value and verifies no interaction.
   - Suggested change: Replace the mock with a stub.

### Rule status

COV-01 ok · COV-02 violated (#1) · COV-03 n/a · DBL-02 violated (#2) · … (every rule ID)
```

## Write new tests

1. Read the class under test and its collaborators. List its public behavior, error paths, and external boundaries.
2. Write the tests, applying the rules.
3. Run the new tests and fix every failure.
4. Check each rule category against the written tests.
   Done when the tests pass and every coverage-list entry has a test.

## Extend existing tests

1. Read the class and the existing test file;
2. Add the tests, applying the rules to the added code only.
3. Run the tests covering the touched file and fix every failure.
4. List rule violations in the untouched existing tests as a note for the user; leave them unchanged.
   Done when the added tests pass and the note is given.

A full review beforehand is optional; the user can request one separately.

## Choose a Test Boundary

- Pure logic with no side effects → unit test.
- Component interactions or an application boundary → integration test.
- A critical user flow that must work end-to-end → E2E test.

Classify resource size separately from test level: **small** tests use one process with no I/O, **medium** tests use local resources such as a test database, and **large** tests require external services or multiple machines. Prefer the smallest resource footprint that proves the behavior.

## Writing Good Tests

### Test State, Not Interactions

```php
// Good: Tests what the operation does (state-based)
public function testListTasks_GivenTasksWithDifferentCreationDates_ReturnsNewestFirst(): void
{
    $tasks = $this->taskService->listTasks(sortBy: 'createdAt', sortOrder: 'desc');

    self::assertGreaterThan($tasks[1]->createdAt, $tasks[0]->createdAt);
}

// Bad: Tests how the operation works internally (interaction-based)
public function testListTasks_GivenDescendingCreationDate_QueriesInDescendingOrder(): void
{
    $this->connection->expects(self::once())
        ->method('execute')
        ->with(self::stringContains('ORDER BY created_at DESC'));

    $this->taskService->listTasks(sortBy: 'createdAt', sortOrder: 'desc');
}
```

### DAMP Over DRY in Tests

```php
// DAMP: Each test is self-contained and readable
public function testCreate_GivenEmptyTitle_ThrowsInvalidArgumentException(): void
{
    $this->expectException(InvalidArgumentException::class);

    Task::create(title: '', assigneeId: 'user-1');
}

public function testCreate_GivenTitleWithWhitespace_TrimsWhitespace(): void
{
    $task = Task::create(title: '  Buy groceries  ', assigneeId: 'user-1');

    self::assertSame('Buy groceries', $task->title);
}
```

### Prefer Real Implementations Over Mocks

Preference order (most to least preferred):

1. Real implementation → Highest confidence, catches real bugs
2. Fake → In-memory version of a dependency (e.g., fake DB)
3. Stub → Returns canned data, no behavior
4. Mock (interaction) → Verifies method calls — use sparingly

### Use the Arrange-Act-Assert Pattern

```php
public function testIsOverdue_GivenDeadlineHasPassed_ReturnsTrue(): void
{
    // Arrange
    $task = Task::create(
        title: 'Test',
        deadline: new DateTimeImmutable('2025-01-01'),
    );

    // Act
    $isOverdue = $task->isOverdue(new DateTimeImmutable('2025-01-02'));

    // Assert
    self::assertTrue($isOverdue);
}
```

### One Assertion Per Concept

```php
// Good: Each test verifies one behavior
public function testCreate_GivenEmptyTitle_ThrowsInvalidArgumentException(): void
{
    $this->expectException(InvalidArgumentException::class);
    Task::create(title: '');
}

public function testCreate_GivenTitleWithWhitespace_TrimsWhitespace(): void
{
    $task = Task::create(title: '  hello  ');

    self::assertSame('hello', $task->title);
}

public function testCreate_GivenTitleExceedingMaximumLength_ThrowsInvalidArgumentException(): void
{
    $this->expectException(InvalidArgumentException::class);
    Task::create(title: str_repeat('a', 256));
}

// Bad: Everything in one test
public function testIsValid_GivenEmptyValidAndOverlongTitles_ReturnsExpectedValidity(): void
{
    self::assertFalse(TaskTitle::isValid(''));
    self::assertTrue(TaskTitle::isValid('hello'));
    self::assertFalse(TaskTitle::isValid(str_repeat('a', 256)));
}
```

### Prefer Exact Assertions

```php
// Avoid deriving the expected value with the same logic as production.
self::assertSame(5 * 10 + 3, $result);

// State the independently known expected value.
self::assertSame(53, $result);
```

### Name Tests with a Consistent Template

```php
// Good: Names follow the template and read like a specification
public function testCompleteTask_GivenIncompleteTask_SetsCompletedStatusAndTimestamp(): void
{
    $task = $this->taskService->completeTask($this->task->id);

    self::assertSame('completed', $task->status);
    self::assertInstanceOf(DateTimeImmutable::class, $task->completedAt);
}

public function testCompleteTask_GivenUnknownTask_ThrowsNotFoundException(): void
{
    $this->expectException(NotFoundException::class);

    $this->taskService->completeTask('missing-task');
}

public function testCompleteTask_GivenAlreadyCompletedTask_PreservesCompletionTimestamp(): void
{
    $task = $this->taskService->completeTask($this->completedTask->id);

    self::assertEquals($this->completedTask->completedAt, $task->completedAt);
}

public function testCompleteTask_GivenTaskWithAssignee_NotifiesAssignee(): void
{
    $this->notifier->expects(self::once())
        ->method('notifyTaskAssignee')
        ->with($this->task->assigneeId);

    $this->taskService->completeTask($this->task->id);
}

// Bad: The result segment is vague
public function testCompleteTask_GivenTask_Works(): void
{
    $task = $this->taskService->completeTask($this->task->id);

    self::assertSame('completed', $task->status);
}

public function testCompleteTask_GivenUnknownTask_HandlesErrors(): void
{
    $this->expectException(NotFoundException::class);

    $this->taskService->completeTask('missing-task');
}
```

## Common Rationalizations

| Rationalization                                    | Reality                                                                                                                                                  |
| -------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------- |
| "I'll write tests after the code works"            | You won't. And tests written after the fact test implementation, not behavior.                                                                           |
| "This is too simple to test"                       | Simple code gets complicated. The test documents the expected behavior.                                                                                  |
| "Tests slow me down"                               | Tests slow you down now. They speed you up every time you change the code later.                                                                         |
| "I tested it manually"                             | Manual testing doesn't persist. Tomorrow's change might break it with no way to know.                                                                    |
| "The code is self-explanatory"                     | Tests ARE the specification. They document what the code should do, not what it does.                                                                    |
| "It's just a prototype"                            | Prototypes become production code. Tests from day one prevent the "test debt" crisis.                                                                    |
| "Let me run the tests again just to be extra sure" | After a clean test run, repeating the same command adds nothing unless the code has changed since. Run again after subsequent edits, not as reassurance. |

## Red Flags

- Guessing the test command instead of checking what this repository actually uses
- Tests that pass on the first run (they may not be testing what you think)
- "All tests pass" but no tests were actually run
- Running the same test command twice in a row without any intervening code change

## Verification

After completing any implementation:

- [ ] The full suite passes when run with the repository's own PHP test command
- [ ] Coverage hasn't decreased (if tracked)
