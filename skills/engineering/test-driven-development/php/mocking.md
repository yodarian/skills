# Mocking and test doubles

PHPUnit versions of the guidance in [../mocking.md](../mocking.md). Use this when a test needs a
dependency that is slow, nondeterministic, unavailable, or side-effecting.

## Prefer real behavior

Choose the simplest double that gives reliable feedback:

1. real implementation
2. fake, such as an in-memory implementation
3. stub, which returns controlled data
4. mock, which verifies an interaction

Real implementations provide the strongest confidence. A fake keeps the test
fast while preserving the dependency's useful behavior. A stub controls an
input. A mock verifies a call and should be the least common choice.

Do not mock classes and modules owned by the application merely to avoid
constructing them. Tests that mock internal collaborators often verify wiring
instead of behavior and become brittle during refactoring.

## Mock system boundaries

Mocks are appropriate at boundaries such as:

- payment, email, or other external APIs
- time and randomness
- the filesystem when a real temporary filesystem is not suitable
- a database when a real test database or adapter test is not practical

Inject the boundary dependency instead of constructing it inside the module:

```php
interface PaymentGateway
{
    public function charge(int $amountInCents): PaymentResult;
}

final class Checkout
{
    public function __construct(
        private PaymentGateway $paymentGateway,
    ) {
    }

    public function handle(Cart $cart): Order
    {
        $payment = $this->paymentGateway->charge($cart->totalInCents());

        return Order::paid($cart, $payment->transactionId());
    }
}
```

The seam is explicit and the production module does not know which adapter
provides the payment behavior.

## Prefer fakes for application-owned boundaries

When a dependency is application-owned and has meaningful behavior, prefer a
small fake:

```php
final class InMemoryPaymentGateway implements PaymentGateway
{
    /** @var list<int> */
    private array $chargedAmounts = [];

    public function charge(int $amountInCents): PaymentResult
    {
        $this->chargedAmounts[] = $amountInCents;

        return PaymentResult::successful('transaction-1');
    }

    /** @return list<int> */
    public function chargedAmounts(): array
    {
        return $this->chargedAmounts;
    }
}
```

Use the fake to test the checkout result. Test the fake itself only when its
behavior is substantial enough to warrant an adapter test.

## Use mocks sparingly

Use a PHPUnit mock when the external interaction is the behavior under test
or when the real boundary would send an email, charge a card, or make a
nondeterministic request.

```php
public function testSend_WhenMessageIsValid_SendsOneEmail(): void
{
    $mailer = $this->createMock(Mailer::class);
    $mailer->expects(self::once())
        ->method('send')
        ->with(self::callback(
            static fn (Email $email): bool =>
                $email->recipient() === 'ada@example.test',
        ));

    $service = new SendWelcomeEmail($mailer);

    $service->send(User::named('Ada Lovelace', 'ada@example.test'));
}
```

Keep the expectation at the boundary and assert the meaningful interaction.
Do not assert incidental call order, internal helper calls, or every method
the module happens to use.

## Mocking warning signs

Stop and reconsider when a test:

- mocks several application classes
- verifies private or internal method calls
- needs a long chain of `expects` clauses
- duplicates production branching inside a mock callback
- passes while the real adapter would fail
- breaks after a refactor that preserves public behavior

If a test needs many mocks, look for a missing seam, a shallow module, or a
test that is exercising too much behavior at once. Split the behavior or
introduce a real interface only when the dependency actually varies.
