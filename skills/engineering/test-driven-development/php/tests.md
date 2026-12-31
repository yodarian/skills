# Good and bad tests

PHPUnit versions of the examples in [../tests.md](../tests.md). Use them when
deciding whether a test proves behavior or couples itself to the current
implementation. Test names follow [PHP.md](./PHP.md).

## Good tests

Test through the public interface and assert an outcome a caller cares about.
Use real domain objects where they are fast and deterministic.

```php
public function testCreate_WithValidData_ReturnsValidObject(): void
{
    $result = $this->userCreator->create(
        name: 'Ada Lovelace',
        email: 'ada@example.test',
    );

    self::assertSame('Ada Lovelace', $result->name());
    self::assertSame('ada@example.test', $result->email());
}
```

This test survives internal refactors because it describes what the public
operation returns, not how it constructs the object.

Keep the story visible. DAMP tests, meaning descriptive and meaningful
phrases, may repeat a small amount of setup when that makes the scenario
obvious.

```php
public function testCreate_WithBlankName_ThrowsValidationException(): void
{
    $this->expectException(ValidationException::class);

    $this->userCreator->create(
        name: ' ',
        email: 'ada@example.test',
    );
}
```

Use one assertion group per behavior. Several assertions are appropriate when
they describe one result, such as the fields of the object returned by
`create`.

## Bad tests

Do not assert private methods, internal call order, or the exact collaborators
used to produce a result.

```php
public function testCreate_CallsRepositorySave(): void
{
    $repository = $this->createMock(UserRepository::class);
    $repository->expects(self::once())
        ->method('save');

    $this->userCreator->create('Ada Lovelace', 'ada@example.test');
}
```

This test can pass while creation is wrong, and it breaks when the
implementation changes from a repository call to another valid persistence
strategy. Prefer checking the public result or retrieving the user through the
public read interface.

Do not bypass the interface to inspect internal storage:

```php
public function testCreate_WritesExpectedDatabaseRow(): void
{
    $this->userCreator->create('Ada Lovelace', 'ada@example.test');

    $row = $this->database->query('SELECT * FROM users')->fetch();

    self::assertSame('Ada Lovelace', $row['name']);
}
```

If the contract is that a created user can be retrieved, test that contract
through the reader. Reserve direct database assertions for the database
adapter's own integration tests.

Avoid tautological expectations that recompute the answer using the same
algorithm as production code:

```php
// Weak: the expected value repeats the implementation's calculation.
$expected = array_sum(array_map(
    static fn (LineItem $item): int => $item->priceInCents(),
    $items,
));

self::assertSame($expected, $calculator->total($items));
```

Prefer a small independent example:

```php
self::assertSame(
    1500,
    $calculator->total([
        LineItem::fromPriceInCents(1000),
        LineItem::fromPriceInCents(500),
    ]),
);
```

## Test shape

Use Arrange, Act, Assert. Keep the action easy to find and make the assertion
describe the behavior.

```php
public function testAccept_WhenInvitationIsValid_MarksInvitationAsAccepted(): void
{
    // Arrange
    $invitation = Invitation::issued(
        expiresAt: new DateTimeImmutable('+1 day'),
    );

    // Act
    $accepted = $this->acceptInvitation->handle($invitation);

    // Assert
    self::assertTrue($accepted->isAccepted());
}
```

Each test should establish its own state or use an isolated fixture. Avoid
order dependence, shared mutable state, real time, and random values that make
failures difficult to reproduce.
