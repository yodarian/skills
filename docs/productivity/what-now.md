## What it does

`what-now` tells you which skill to start next. It knows the Workflow, the
entry points, and the standalone skills, reads your situation from your
message and the repository, and recommends one skill with the reason and what
to bring.

It only recommends. It never starts another skill for you.

## When to reach for it

Invoke it when you are between steps, are unsure which skill fits, or have
forgotten what exists. Typical moments: you finished an interview and wonder
what follows, a ticket is done, or you have a vague problem and no idea where
to start.

Choose a specific skill directly when you already know it. Choose `wtf` when
you need an explanation and not a next step.

## Phase boundaries

When you are between two phases, it also tells you whether to continue, clear
the context, write a `handover`, or delegate to a subagent. The reasoning
lives in `PHASE-BOUNDARIES.md` next to the skill.

## Common questions

**Does it run the skill it recommends?**

No. Most skills here are user-invoked, so you start them by name.

**How does it stay current?**

It is a map of the other skills. `AGENTS.md` requires updating it whenever a
skill is added, renamed, removed, or changes its place in the Workflow.

**Does it cover experiments?**

No, only when you name one.

## It's working if

- It names one skill and a reason, not a list of every option.
- The recommendation matches the stage your work is actually in.
- It tells you what to have ready, such as a specification path.
- At a phase boundary it gives a context move with its reason.

## Where it fits

A standalone, user-invoked productivity skill that sits beside the Workflow
and points into it. `skill-authoring` keeps it in sync.
