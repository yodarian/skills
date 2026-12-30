---
name: codebase-design
description: Design deep PHP modules with small interfaces, deliberate seams, and testable implementations. Use when shaping a module, improving testability, or deciding where variation belongs.
metadata:
  credits:
    skill: codebase-design
    author: Matt Pocock
    organisation: Matt Pocock
    url: "https://github.com/mattpocock/skills/blob/main/skills/engineering/codebase-design/SKILL.md"
---

# Codebase Design

Design **deep modules**: put substantial behavior behind a small interface at
a deliberate seam. Use this vocabulary when designing or restructuring code.
The aim is leverage for callers, locality for maintainers, and tests that
exercise behavior through the same interface as production callers.

## Vocabulary

Use these terms consistently:

**Module**: anything with an interface and an implementation. A function,
class, package, or tier-spanning slice can be a module.

**Interface**: everything a caller must know to use a module correctly. This
includes types, invariants, ordering, error modes, configuration, and
performance characteristics.

**Implementation**: the code hidden behind the interface.

**Depth**: the amount of behavior a caller can use for the amount of interface
it must learn. A deep module hides substantial complexity behind a small
interface. A shallow module exposes nearly as much complexity as it contains.

**Seam**: the location where a module's interface lives and where behavior can
be changed without editing every caller. A seam is a design location, not a
synonym for the module itself.

**Adapter**: a concrete implementation that satisfies an interface at a seam.
The word describes the adapter's role, not the complexity inside it.

**Leverage**: the capability callers gain per unit of interface they learn.

**Locality**: the concentration of change, bugs, knowledge, and verification
inside one module.

Use `seam` or `interface` for a design location. Avoid using `boundary` as a
general replacement, because it has a separate meaning in domain modeling.

Completion criterion: the design discussion uses the vocabulary consistently
and names the module, interface, implementation, and seam under consideration.

## Find depth

Start with the caller's need, then look for complexity that can move behind a
smaller interface. Ask:

- Can the number of methods be reduced?
- Can parameters become a meaningful value object?
- Can the module own a policy instead of exposing its decisions?
- Can callers receive a result instead of coordinating side effects?
- Can one seam hide multiple implementation steps?

Compare the interface, not the line count. A deep module has a small surface
and a behavior-rich implementation:

```text
Small interface
        |
        v
Behavior-rich implementation
```

A shallow module exposes many methods, options, and sequencing rules while
doing little work behind them:

```text
Large interface
        |
        v
Thin pass-through implementation
```

Use the deletion test: imagine removing the module. If its complexity
reappears across many callers, the module is earning its place. If almost
nothing changes except a forwarding call, the module may be a pass-through.

Completion criterion: the proposed interface hides the complexity that would
otherwise spread across callers, or the design explicitly records why it does
not.

## Place the seam

Put the seam where callers need stable behavior and implementations may vary.
Do not introduce an abstraction merely because variation is imaginable. One
adapter is a possible future seam. Two materially different adapters make the
seam real.

Prefer dependency injection at a real seam:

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

The `Checkout` interface is the behavior callers need. The payment adapter
can vary without making callers coordinate payment details.

Avoid hiding a dependency that the module constructs internally:

```php
final class Checkout
{
    public function handle(Cart $cart): Order
    {
        $gateway = new StripePaymentGateway(getenv('STRIPE_KEY'));

        return Order::paid(
            $cart,
            $gateway->charge($cart->totalInCents())->transactionId(),
        );
    }
}
```

This mixes policy with adapter construction and makes the module harder to
test through its interface.

Completion criterion: each dependency that varies or needs controlled testing
enters through a named seam, while incidental implementation details remain
inside the module.

## Design for testability

The interface is the test surface. Tests should cross the same seam as
callers. If a test must reach into private methods, internal properties, or
implementation-specific call order, reconsider the module's shape.

Prefer modules that:

1. accept dependencies instead of creating them
2. return meaningful results instead of requiring callers to inspect mutated
   state
3. expose a small surface with clear error behavior
4. keep policy in one implementation rather than distributing it across
   callers

```php
final class DiscountCalculator
{
    public function calculate(Cart $cart): Discount
    {
        if ($cart->subtotalInCents() >= 10_000) {
            return Discount::percentage(10);
        }

        return Discount::none();
    }
}
```

The returned value gives callers and tests a stable result. They do not need
to know how the discount decision was calculated.

Use an internal seam when the implementation needs one for its own tests, but
keep that seam out of the public interface unless callers genuinely need it.

Completion criterion: tests can verify the module's meaningful behavior
through its public interface without reproducing its implementation.

## Relationships

- A **Module** presents one **Interface** and hides an **Implementation**.
- **Depth** measures the leverage provided by that interface.
- A **Seam** is where the interface lives.
- An **Adapter** satisfies the interface at the seam.
- **Depth** creates **Leverage** for callers and **Locality** for maintainers.

## Go deeper

When a cluster of shallow modules needs consolidation, read
[DEEPENING.md](./DEEPENING.md). It classifies dependencies, protects seam
discipline, and explains how to replace shallow tests with tests at the deep
module's interface.

When the right interface is uncertain, read
[DESIGN-IT-TWICE.md](./DESIGN-IT-TWICE.md). It provides a structured process
for comparing radically different interfaces before choosing one.

## Use this skill with TDD

When a behavior change needs a test seam, use this skill to decide where the
test should enter the module. Then use
[test-driven-development](../test-driven-development/SKILL.md) to write the
failing PHPUnit test, make it pass, and refactor while green.

Completion criterion: the chosen test seam is part of the module's real
interface, not a testing-only shortcut around it.
