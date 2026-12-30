## What it does

`handover` writes the current conversation into a short document so a fresh
agent session can continue the work. It captures the goal, the state, the
decisions and dead ends, the repositories involved, and which skills the next
agent should call.

It links to specs, tickets, ADRs, commits, and pull requests instead of
copying them.

## When to reach for it

Invoke it when a conversation has grown long, the context is degrading, or
you want to continue the work in a new session or a different harness. Pass
what the next session is for, for example `/handover implement ticket 3`, and
the document is tailored to it.

## Where it goes

The document is saved to
`<home-repo>/.scratch/handovers/<slug>-<date-time>.md`. Scratch files are not
committed and are disposable. You get the path and a short starter prompt to
paste into the new session.

## Common questions

**How is it different from a harness's built-in compaction?**

Compaction shrinks the conversation inside the same session. `handover` writes
a standalone file you can read, edit, and give to any fresh session.

**Can the next agent trust it?**

Treat it as a snapshot. The document is dated and tells the next agent to
verify branches, pull requests, and the working tree before acting.

**What about secrets?**

API keys, tokens, passwords, connection strings, and personal data are
replaced with named placeholders.

**What if a decision exists only in the conversation?**

The document flags it and names the skill that records it, such as
`to-glossary` or `domain-modeling`.

## It's working if

- The document is dated and carries the staleness warning.
- A fresh agent can state the goal, state, and next step from it alone.
- Artifacts are linked, not copied.
- Dead ends are listed so they are not repeated.
- No secrets appear in the file.

## Where it fits

It is a support skill for any workflow step. Use it between steps or sessions,
for example after `workflow-03-to-tickets` and before
`workflow-04-implement`.
