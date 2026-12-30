## What it does

`architecture-review` scans a PHP codebase for **deepening opportunities**:
places where shallow modules could become deep ones. It writes a visual HTML
report with a before and after diagram for each candidate, then works through
the candidate you pick.

It uses the `codebase-design` vocabulary (module, interface, depth, seam,
adapter, leverage, locality) and the project's glossary and ADRs.

## When to reach for it

Invoke it when a part of the codebase is hard to understand or test, or when
you want a periodic architecture check. It starts from recently changed code,
because deepening pays off where change keeps happening. You can also name a
module, subsystem, or pain point to scope it.

## Where the report goes

The report is written to
`<home-repo>/.scratch/visuals/architecture-review-<project>-<date>/report.html`
and opened for you. Scratch files are disposable. Decisions worth keeping end
up in the glossary or an ADR instead.

## Common questions

**Does it propose new interfaces?**

Not in the report. After you pick a candidate, you work out the module shape
together, and the `codebase-design` design-it-twice pattern is available for
comparing alternatives.

**Will it re-suggest things I already rejected?**

Not if the reason was recorded. When you reject a candidate for a lasting
reason, it offers an ADR so later reviews skip it.

**What if a candidate contradicts an ADR?**

It appears only when the friction justifies reopening the ADR, and the card
says so.

**Does it refactor anything?**

No. It ends with an agreed design and recommends the next workflow step.

## It's working if

- The scope is named and justified, usually by recent churn.
- Every candidate passes the deletion test.
- Each card has a before and after diagram and uses glossary terms.
- The report has a single top recommendation.
- Glossary updates and ADRs are recorded as decisions settle.

## Where it fits

It sits outside the numbered workflow as a design tool. Its output feeds
`workflow-01-shared-understanding-with-docs` or `workflow-02-to-spec` when the
chosen refactor needs planning.
