## What it does

`workflow-03-to-tickets` turns a confirmed specification into small,
dependency-aware implementation tickets. Each ticket is a narrow vertical
slice with observable acceptance criteria and verification steps.

The defining constraint is approval before writing: the developer reviews the
ticket boundaries and blocking edges before any ticket files are created.

It uses two slicing passes. The first preserves complete vertical behavior.
The second creates smaller review slices so each ticket answers one reviewer
question and produces an understandable diff.

## When to reach for it

Invoke it after `workflow-02-to-spec` has produced a confirmed, unblocked
specification.

Tickets are written to `<home-repo>/.scratch/<projectname>/<slug>/issues/`,
next to the spec they come from.

## Vertical slices and blockers

Tickets should deliver complete, independently verifiable behavior rather
than one horizontal layer at a time. Each ticket declares only the tickets
that genuinely block it. Foundations and high-risk work come first, while
independent slices remain visible as parallel opportunities.

After the vertical pass, split further when a ticket changes multiple
behaviors or domain decisions, combines refactoring with behavior, needs
unrelated test strategies, or has more than three acceptance criteria. Each
review slice has one behavior or enabling seam, one primary domain concept,
one focused verification group, and explicit exclusions.

## Common questions

**Does it create one combined task list?**

No. It creates one numbered Markdown file per approved ticket.

**How small should a ticket be?**

Small enough to answer one reviewer question in one focused pass. File count
is only a warning signal. Cohesion, decisions, acceptance criteria, and
verification scope are the stronger limits.

**Does it write tickets before I approve them?**

No. It presents the proposed breakdown and waits for explicit approval.

**Does it publish to GitHub or another issue tracker?**

No. This workflow writes local Markdown handoffs under `.scratch/<projectname>/<slug>/issues/`.

## It's working if

- The source specification is confirmed and unblocked.
- Every ticket is small, behavior-focused, and independently verifiable.
- Every ticket has one review question and an understandable expected diff.
- Blocking edges are explicit and justified.
- The developer approves the breakdown before files are written.
- Tickets are numbered in dependency order.
- Existing unfinished ticket work is not overwritten.

## Where it fits

This is workflow step 03, after shared understanding and specification. It
hands a reviewed ticket set to the implementation workflow.
