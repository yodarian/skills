# Design it twice

Use this reference when a deepening candidate has more than one plausible
interface. The first interface is a hypothesis. Compare materially different
designs before committing to one.

## Frame the problem

Before exploring alternatives, explain the candidate to the developer:

- the behavior the interface must provide
- constraints and invariants it must preserve
- dependencies and their categories from `DEEPENING.md`
- what belongs behind the seam
- a small PHP sketch that illustrates the constraints without proposing the
  final interface

Show this framing before starting parallel design exploration so the developer
can correct the problem definition while the alternatives are being prepared.

Completion criterion: the candidate module, constraints, dependencies, and
decision to be made are explicit.

## Explore independent designs

Use at least three fresh-context agents when the task benefits from parallel
exploration. Each agent must design a radically different interface, not a
minor variation of the first proposal. Give each agent the same problem
framing and a different design pressure:

1. minimize the interface, aiming for one to three entry points
2. maximize flexibility for confirmed use cases
3. optimize the most common caller so its default path is simple
4. when relevant, use a ports-and-adapters design for cross-seam dependencies

Each agent should return:

1. the interface, including parameters, invariants, ordering, and error modes
2. a PHP usage example
3. the behavior hidden behind the seam
4. the dependency and adapter strategy
5. trade-offs, including where depth and leverage become thin

Give each agent a separate technical brief with the relevant file paths,
coupling details, dependency category, and domain vocabulary. Do not let one
agent read another agent's proposal before producing its own.

Completion criterion: at least three independent interfaces are documented,
each with a usage example, hidden implementation, dependency strategy, and
trade-offs.

## Compare and recommend

Present the designs sequentially so each can be understood on its own. Then
compare them using:

- **Depth**: how much behavior each interface hides
- **Locality**: where change and knowledge remain concentrated
- **Seam placement**: whether the seam isolates real variation
- **Caller cost**: how much each caller must learn and coordinate
- **Test surface**: whether behavior can be tested through the interface

Recommend one design and explain why. If a hybrid genuinely improves depth
and locality, describe the combination and the cost it introduces. Be
opinionated rather than presenting an unranked menu.

Completion criterion: the developer has a ranked comparison, a recommendation,
and a clear explanation of the rejected alternatives.
