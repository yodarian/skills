---
name: what-now
description: Recommend the next skill or workflow step for the developer's current situation. A router over the skills in this repository.
argument-hint: "Where are you, and what do you want to do?"
metadata:
  credits:
    skill: ask-matt
    author: Matt Pocock
    organisation: Matt Pocock
    url: "https://github.com/mattpocock/skills/blob/main/skills/engineering/ask-matt/SKILL.md"
disable-model-invocation: true
---

# What Now

The developer does not remember every skill. Say which one to start next, and
why.

This skill only recommends. It never starts another skill: the user starts
user-invoked skills by name, and a skill cannot call one.

The summaries below are for orientation. Before describing what a skill does,
or advising a step be skipped, read that skill's `SKILL.md` (and its docs page
at `docs/<bucket>/<skill>.md` when the question is about intended use).

## Find the situation

Take it from the user's message. When it is missing or unclear, read the
evidence before asking: the current branch and `git status`, the latest
conversation turns, and in the Home Repo the tickets under
`<home-repo>/.scratch/<project>/<slug>/issues/`, the specs under `<home-repo>/docs/<project>/`,
and any handover under `<home-repo>/.scratch/handovers/`. Ask one question
only when the evidence leaves two plausible situations.

Completion criterion: the situation is stated in one sentence, and the
workflow stage it sits in is named.

## The workflow: idea to shipped

The **Workflow** is the numbered chain of user-invoked skills. Most work runs
along it.

1. **`workflow-01-shared-understanding-with-docs`** turns an unclear task into
   a **shared understanding** by interview, and records glossary terms and
   ADRs as they resolve. Start here when working in a project with a
   `GLOSSARY.md`. Use **`shared-understanding`** instead when only the intent
   should be saved, with no glossary or ADR updates.
2. **Branch: are questions blocked on someone else?** Run
   **`create-questionnaires`** to write the developer and stakeholder
   questionnaires, and return once they are answered.
3. **`workflow-02-to-spec`** turns the confirmed shared understanding into a
   **specification** without reopening the interview.
4. **`workflow-03-to-tickets`** splits the specification into
   dependency-aware **vertical slice** **tickets**.
5. **`workflow-04-implement`** implements one ticket at a time, test-first,
   with review, and stops after each ticket. It drives
   **`test-driven-development`** and **`code-review`** itself. Start a fresh
   context window per ticket.
6. **Before the branch goes up for review:** **`reviewable-history`** rewrites
   the commits into reviewable slices, **`blast-radius`** classifies merge
   danger (one-way door or two-way door), and **`unslop`** cleans the pull
   request description and commit messages.
7. **`workflow-05-improve`** closes the loop. It reviews the session and
   proposes changes to the agent's environment: skills, `AGENTS.md`, checks,
   standards, docs. Run it in the session it looks back on, or point it at the
   session's log.

Keep steps 1 to 3 in one unbroken context window so the interview, the
specification, and the tickets build on the same thinking. Each ticket in step
5 starts fresh. Read [PHASE-BOUNDARIES.md](PHASE-BOUNDARIES.md) when the
question is whether to continue, clear, hand over, or delegate.

## Entry points

A starting situation that merges onto the workflow:

- **Unclear what to build or how**: step 1.
- **Not sure the code is in good shape**: **`architecture-review`** surfaces
  deepening candidates as an HTML report. Picking one produces an idea that
  enters at step 1.
- **Legacy code with no tests**: **`tdr-candidate-analysis`** to find classes
  worth a Technical Debt Report.
- **PHPStan is red**: **`fixing-phpstan-errors`** (model-invoked, so the agent
  may reach for it on its own).

## Underneath

Model-invoked skills that run beneath the others. Reach for them directly
when the words or the design, not the process, are the problem:

- **`domain-modeling`**: challenge a fuzzy term and record a hard-to-reverse
  decision as an ADR.
- **`codebase-design`**: design a **deep module** with a small interface at a
  clean **seam**.
- **`writing-for-agents`**: write documents that agents read.

## Standalone

Off the workflow entirely:

- **`show-me`**: a visual explanation of the current topic.
- **`wtf`**: restate the last output in plain language when it did not land.
- **`to-glossary`**: turn terms from the conversation into glossary entries.
- **`handover`**: write the conversation into a file for a fresh session.
- **`unslop`**: remove AI tells from human-facing writing.
- **`readme-maintenance`**: create or refresh a project README.
- **`skill-authoring`**: create or change a skill in this repository.

Skills in `experiments/` are not part of any flow. Mention one only when the
user names it.

## Respond

1. State the situation and the stage in one sentence.
2. Recommend one next skill by name, with the reason in one or two sentences.
   Add a second only when the situation is a genuine fork, and say what
   decides it.
3. Tell the user how to start it and what to have ready (for example the
   specification path or the ticket).
4. When the user is at a phase boundary, give the context move from
   [PHASE-BOUNDARIES.md](PHASE-BOUNDARIES.md) as well.

When no skill fits, say so and suggest working without one.

Completion criterion: the user knows which skill to start, why, and what to
bring, without having to read any skill themselves.
