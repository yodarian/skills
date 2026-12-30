# Deepening modules

Use this reference when consolidating a cluster of shallow modules into one
deep module. Keep the vocabulary from `SKILL.md`: module, interface,
implementation, seam, and adapter.

## Classify dependencies

The dependency category determines whether the implementation can move behind
the seam and how the deep module should be tested.

### In-process

Pure computation and in-memory state have no external I/O. They are usually
safe to deepen directly. Merge the behavior behind the new interface and test
that interface with real values.

```php
final class PriceCalculator
{
    public function total(Cart $cart): int
    {
        return array_sum(
            array_map(
                static fn (LineItem $item): int => $item->priceInCents(),
                $cart->items(),
            ),
        );
    }
}
```

No adapter is needed when the module has no varying dependency.

### Locally substitutable

Some dependencies perform I/O but have a reliable local stand-in, such as a
test database or in-memory filesystem. Deepen the module and run its tests
against that stand-in. Keep the seam internal when callers do not need to
choose the adapter.

### Remote but owned

An internal service or another system owned by the team can vary by transport.
Define a port, represented by a PHP interface, at the seam. Keep policy in the
deep module and inject an HTTP, queue, or in-memory adapter.

```php
interface InventoryPort
{
    public function reserve(ProductId $productId, int $quantity): Reservation;
}

final class PlaceOrder
{
    public function __construct(
        private InventoryPort $inventory,
    ) {
    }

    public function handle(OrderDraft $draft): Order
    {
        $this->inventory->reserve($draft->productId(), $draft->quantity());

        return Order::place($draft);
    }
}
```

Test the policy through `PlaceOrder` with an in-memory adapter. Test the HTTP
or queue adapter separately against its transport contract.

### Truly external

Third-party services such as payment, email, and shipping providers are not
under the application's control. Inject them through a port and provide a
controlled adapter in tests. Use a mock only when the external interaction is
the behavior being verified or a real adapter would create an unwanted side
effect.

Completion criterion: every dependency is classified, the adapter strategy is
explicit, and the deep module's tests cross its intended interface.

## Keep seams earned

One adapter makes a seam hypothetical. Two materially different adapters make
it real, commonly a production adapter and a test adapter. Do not create a
port solely to satisfy a speculative future.

Keep internal seams private to the implementation. A test may use an internal
seam to isolate a difficult detail, but callers should not learn it unless the
behavior is part of the module's interface.

Completion criterion: each public seam has a current reason to exist and
internal seams have not leaked into the interface.

## Replace, do not layer

When deepening a cluster:

1. write tests at the new deep module's interface
2. move the behavior behind that interface
3. remove shallow tests that only verify the old internal modules
4. keep adapter tests for adapter-specific transport or persistence behavior

Do not keep every old unit test by default. If the old test reaches past the
new interface, it protects implementation structure rather than behavior.
Tests should survive internal refactors because they assert observable results.

Completion criterion: the deep module has interface-level behavior tests and
obsolete shallow tests have been removed or their remaining purpose is clear.
