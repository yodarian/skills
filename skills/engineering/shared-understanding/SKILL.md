---
name: shared-understanding
description: Interview the developer one question at a time to turn an unclear task into a confirmed shared understanding, saved as a statement of intent.
metadata:
  credits:
    - skill: interview-me
      author: Addy Osmani
      organisation: Addy Osmani
      url: "https://github.com/addyosmani/agent-skills/blob/main/skills/interview-me/SKILL.md"
    - skill: grilling
      author: Matt Pocock
      organisation: Matt Pocock
      url: "https://github.com/mattpocock/skills/blob/main/skills/productivity/grilling/SKILL.md"
disable-model-invocation: true
---

# Shared Understanding

Turn an unclear task into a shared understanding before planning or
implementation begins. The developer remains the decision-maker; the agent's
job is to expose assumptions, ask the next useful question, and keep the
emerging model coherent.

## Start with a working hypothesis

Write one sentence describing the current interpretation of the task. Include
an honest confidence number from 0 to 100% and the most important unknowns.
Treat the hypothesis as something the developer can correct, not as a
conclusion.

Start at a confidence you can defend. A high number is wrong if you cannot
predict the developer's reaction to the next three questions you would ask.
When confidence is below about 70%, add a brief reason: what is still
unresolved or missing.

Use `🧭` to mark the working hypothesis:

```text
🧭 **Working understanding**: <current interpretation>. Confidence: <0-100>%, missing: <what is still unresolved>.
```

## Interview one question at a time

Ask exactly one focused question per turn. Include your current best guess and
why it is a useful question. Wait for the answer before asking anything else.

Use this format for every interview turn:

```text
❓ **Question**: <one focused question>

💡 **My recommendation**: <the current best guess, with a brief reason>
```

Word the question so that a simple "yes" accepts the recommendation. Offer
choices only when they represent real alternatives. Never combine separate
decisions under one question.

Prefer questions that resolve a decision rather than collect trivia. Look up
repository facts yourself. Ask the developer only about intent, priorities,
trade-offs, constraints, and decisions that cannot be established from the
workspace.

When an answer uses vague or overloaded language, ask for a concrete example
or contrast it with the closest competing interpretation. When the developer
describes what they think they should want, ask what outcome they would choose
if they did not need to justify it to anyone.

## Keep the understanding live

After each answer, update the working interpretation in plain language and
restate the confidence number. Track:

- desired outcome
- who benefits and why now
- observable success
- constraints and non-goals
- unresolved decisions

Mark the update with `📌`:

```text
📌 **Updated understanding**: <what is now settled and what remains open>. Confidence: <0-100>%.
```

If confidence has not visibly risen after three rounds, the questions are
the wrong ones. Step back and reframe before asking the next one.

When documentation is part of the workflow, start
`workflow-01-shared-understanding-with-docs` instead. It composes this
interview with the
`domain-modeling` skill. Plain `shared-understanding` keeps the interview
focused and does not require documentation updates.

## Confirm before handing off

When confidence reaches about 95%, meaning you can predict the developer's
reaction to the next three questions, stop interviewing. Present a short
statement of intent containing the outcome, beneficiaries, reason, success
signal, constraints, and explicit non-goals. Ask the developer to confirm or
correct it.

Mark the final confirmation request with `✅`:

```text
✅ **Proposed shared understanding**: <confirmed intent>

Does this accurately describe what you want?
```

Treat only an explicit confirmation as completion. "Whatever you think",
"sounds good", "sure", and silence are not a yes: restate the intent and ask
again. If the developer corrects
the statement, incorporate the correction and present it again. Do not start
planning, write a specification, create tickets, or change production code in
the same turn as confirmation.

## Save the confirmed intent

Only after the explicit confirmation, write the confirmed statement of intent
to:

```text
<home-repo>/.scratch/<projectname>/<slug>/intent.md
```

Intent documents are working artifacts, not project documentation. They must
live under the Home Repo's `.scratch/` directory and must never be placed in
the Home Repo's `docs/` tree or the target project's root. Derive a short
kebab-case slug from the outcome. Preserve an existing documented intent
location, and update an existing file for the same work rather than creating a
second one. Create directories only at this point.

Saving the intent is the only action allowed in the confirmation turn.

Completion criterion: the file contains exactly the statement the developer
confirmed.

## Hand off unanswered questions

After confirmation, inspect the open-question list. For each unanswered
question, judge whether planning is blocked:

- `⛔` **Blocked**: the answer affects scope, success criteria, business rules,
  or an architectural constraint.
- `🟡` **Can continue**: the current assumption is safe and reversible.

When questions remain, do not call the questionnaire skill yourself. Recommend
that the developer call it:

```text
📨 **Suggested next skill**: `create-questionnaires`

Open questions remain. Call the Skill tool with `"create-questionnaires"` to
classify each question as Developer / research or Stakeholder / product owner
and create the appropriate handoff documents.
```

For every `🟡` question, state the extension seam planning must preserve. If
the answer could change whether an action is allowed, recommend a focused
domain policy or rule object so the eventual answer changes one domain class
rather than application callers.

When no blocking questions remain, recommend
`workflow-02-to-spec` as the next skill:

```text
➡️ **Suggested next skill**: `workflow-02-to-spec`

The shared understanding is confirmed and planning can proceed. Call the
Skill tool with `"workflow-02-to-spec"` to turn it into a specification.
```

## Completion

The skill is complete when the developer has explicitly confirmed the
statement of intent, every material ambiguity is either resolved or recorded
as open, and the confirmed statement is saved. If questions remain, the final
handoff includes the planning judgement and the suggested
`create-questionnaires` call.

Return the confirmed statement of intent with the path it was saved to, and
name the next suitable user-started skill. Do not continue into downstream work automatically.
