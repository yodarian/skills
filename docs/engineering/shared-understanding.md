## What it does

Shared Understanding turns an unclear task into a confirmed shared
understanding before planning or implementation. It walks the decisions of the
task as a tree, asks you to resolve them, and recommends an answer for each.

## When to reach for it

You invoke this skill by typing its name, and the agent will not start it on
its own.

Reach for it when a task has multiple plausible interpretations, hidden
trade-offs, or a success condition that has not been made observable. Use it
before planning, specification writing, or implementation.

## Prerequisites

The target repository and its project instructions should be available.

## Rounds of questions

The skill asks every question whose prerequisites are already settled in one
round. Each question is numbered and comes with a recommended answer worded so
that "yes" accepts it. Your answers unblock the questions that depended on
them, and the next round asks those.

The agent looks up facts itself, using a sub-agent with a fresh context. You
decide intent, priorities, constraints, and trade-offs.

This skill does not record terminology or architectural decisions. Start
`workflow-01-shared-understanding-with-docs` when the interview should also
update the project's glossary and ADRs through `domain-modeling`.

## Common questions

**Does shared understanding produce a plan or implementation?**

No. It ends when you confirm that the agent understands the task. Planning and
implementation are downstream choices.

**Does it ask one question at a time?**

No. It asks a whole round of independent questions at once. Questions that
depend on an open answer wait for a later round.

**When does it stop?**

When no decision is left to ask, every fact has been looked up, and you have
confirmed the shared understanding.

## It's working if

- Each round contains only questions that do not depend on each other.
- Every question carries a recommended answer.
- The agent looks up facts itself instead of asking you.
- Nothing is left silently assumed.

## Where it fits

This is the opening step of an agent-assisted engineering workflow. For work
that should also update the glossary and ADRs, use
`workflow-01-shared-understanding-with-docs`, which calls `domain-modeling`
alongside this skill.
