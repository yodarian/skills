# Worked examples

PHP examples for the loop in [../SKILL.md](../SKILL.md). Each example is one
slice: one test, then its minimal implementation.

## Red

Write the test first. It must fail for the intended reason. A test that passes
immediately proves nothing.

```php
public function testCreateTask_WithTitle_ReturnsPendingTaskWithId(): void
{
    $task = $this->taskService->createTask(title: 'Buy groceries');

    self::assertNotEmpty($task->id());
    self::assertSame('Buy groceries', $task->title());
    self::assertSame(TaskStatus::Pending, $task->status());
}
```

## Green

Write the minimum code that makes the test pass.

```php
public function createTask(string $title): Task
{
    $task = Task::pending(id: $this->ids->next(), title: $title);
    $this->tasks->add($task);

    return $task;
}
```

## Bug fixes: prove it first

When a bug is reported, do not start with the fix. Write a test that
reproduces it and watch it fail, then fix, then watch it pass.

```php
// Bug: completing a task does not record completedAt.
public function testCompleteTask_WithPendingTask_RecordsCompletionTime(): void
{
    $task = $this->taskService->createTask(title: 'Test');

    $completed = $this->taskService->completeTask($task->id());

    self::assertSame(TaskStatus::Completed, $completed->status());
    self::assertInstanceOf(DateTimeImmutable::class, $completed->completedAt());
}
```

The test fails because `completedAt()` is `null`. Only then add the missing
line to `completeTask`, and run the test again. The regression is now guarded.

## Test state, not interactions

Assert the outcome, not which methods were called. This is the PHPUnit form of
the implementation-coupled anti-pattern.

```php
// Good: observes what the operation returns.
public function testList_SortedByCreationDesc_ReturnsNewestFirst(): void
{
    $tasks = $this->taskService->list(sortBy: 'createdAt', descending: true);

    self::assertGreaterThan($tasks[1]->createdAt(), $tasks[0]->createdAt());
}

// Bad: pins the query the implementation happens to run.
public function testList_RunsOrderByQuery(): void
{
    $this->connection->expects(self::once())
        ->method('query')
        ->with(self::stringContains('ORDER BY created_at DESC'));

    $this->taskService->list(sortBy: 'createdAt', descending: true);
}
```

## One assertion concept per test

```php
// Good: each test verifies one behavior.
public function testCreate_WithEmptyTitle_ThrowsValidationException(): void {}
public function testCreate_WithPaddedTitle_TrimsWhitespace(): void {}
public function testCreate_WithOverlongTitle_ThrowsValidationException(): void {}

// Bad: one test hides which behavior failed.
public function testCreate_ValidatesTitles(): void {}
```

## Name tests as specifications

```php
// Good: reads like a specification.
public function testCompleteTask_WithUnknownId_ThrowsTaskNotFound(): void {}
public function testCompleteTask_WhenAlreadyCompleted_LeavesTaskUnchanged(): void {}

// Bad: says nothing about the behavior.
public function testItWorks(): void {}
public function testErrors(): void {}
```

## The Beyonce rule

If you liked it, put a test on it. Refactoring, infrastructure changes, and
migrations are not responsible for catching your bugs. Your tests are.

Arrange, Act, Assert, DAMP tests, and the preference for real implementations
over fakes, stubs, and mocks are covered in [tests.md](./tests.md) and
[mocking.md](./mocking.md).
