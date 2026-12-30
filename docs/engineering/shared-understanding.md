## What it does

Shared Understanding turns an unclear task into a confirmed shared understanding before
planning or implementation. It exposes assumptions, asks the developer to
resolve decisions, and saves the confirmed statement of intent.

The defining constraint is one-question pacing: the skill asks exactly one
focused question per turn and waits for the answer before continuing.

## When to reach for it

You invoke this skill by typing its name, and the agent will not start it on
its own.

Reach for it when a task has multiple plausible interpretations, hidden
trade-offs, or a success condition that has not been made observable. Use it
before planning, specification writing, or implementation.

## Prerequisites

The target repository and its project instructions should be available. If the
work already has notes, glossary entries, or decisions, the skill should read
them before starting new questions.

## One question, one decision

Each turn carries a working hypothesis with a confidence number from 0 to
100%, one question, and the reason that question matters. Repository facts
are looked up by the agent. The developer decides intent, priorities,
constraints, and trade-offs. The interview ends when confidence reaches about
95%, meaning the agent can predict your reaction to its next three questions.

The interview uses a small visual vocabulary:

- `🧭` marks the current working hypothesis.
- `❓` marks the single question for this turn.
- `💡` marks the agent's provisional recommendation.
- `📌` marks the updated understanding after an answer.
- `✅` marks the final confirmation request.

This skill does not record terminology or architectural decisions. Start
`workflow-01-shared-understanding-with-docs` when the interview should also
update the project's glossary and ADRs through `domain-modeling`.

## Common questions

**Does shared understanding produce a plan or implementation?**

No. Its output is a confirmed statement of intent, saved to
`<home-repo>/.scratch/<projectname>/<slug>/intent.md`. Planning and
implementation are downstream choices.

**Can I answer several questions at once?**

You can, but the skill deliberately asks one question at a time so each answer
can reshape the next question.

**Where is the intent saved?**

The confirmed intent is a temporary working artifact under the Home Repo's
`.scratch/` directory. It does not belong in the Home Repo's `docs/` tree or
in the target project's root.

**When does it stop?**

It stops after an explicit confirmation of the restated intent and saves it.
Vague replies such as "sounds good" or "whatever you think" do not count.
Unresolved items remain visible rather than being silently guessed.

## It's working if

- Every turn contains one focused question.
- The agent states its current interpretation and a confidence number that
  rises as answers arrive.
- The developer's language becomes more precise over time.
- Success criteria and non-goals are explicit.
- The developer explicitly confirms the final statement of intent, and it is
  saved to `.scratch/<projectname>/<slug>/intent.md`.

## Where it fits

This is the opening step of an agent-assisted engineering workflow. It hands a
confirmed intent to a planning or specification skill. For work that should
also update the glossary and ADRs, use
`workflow-01-shared-understanding-with-docs`, which calls `domain-modeling`
alongside this skill.
