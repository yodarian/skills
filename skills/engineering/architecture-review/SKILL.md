---
name: architecture-review
description: Scan a PHP codebase for deepening opportunities, present them as a visual HTML report, then work through the chosen candidate with the developer.
metadata:
  credits:
    skill: improve-codebase-architecture
    author: Matt Pocock
    organisation: Matt Pocock
    url: "https://github.com/mattpocock/skills/blob/main/skills/engineering/improve-codebase-architecture/SKILL.md"
disable-model-invocation: true
---

# Architecture Review

Surface architectural friction and propose **deepening opportunities**:
refactors that turn shallow modules into deep ones. The aim is testability
and navigability for developers and agents.

This review is informed by the project's domain model and a shared design
vocabulary:

- Call the Skill tool with `"codebase-design"` for the vocabulary (**module**,
  **interface**, **depth**, **seam**, **adapter**, **leverage**,
  **locality**) and its principles. Use those terms exactly in every
  candidate. [DEEPENING.md](../codebase-design/DEEPENING.md) there covers
  dependency categories and seam discipline.
- Read the domain glossary at `<project-root>/GLOSSARY.md`. Its
  terms name good seams. Read the ADRs beside it: they record decisions this
  review must not re-litigate.

## Choose the scope

Deepening pays off where code keeps changing, so look first at recent churn.

- If the developer named a direction (a module, a subsystem, a pain point),
  take it.
- Otherwise read the commit history (`git log --oneline`) to find hot spots:
  files and areas that keep coming up. If changes are scattered with no clear
  hot spot, widen the net and say so.

Completion criterion: the scope is named, with the reason it was chosen.

## Explore

Start a sub-agent with a fresh context window to walk the scoped code. Give
it the glossary, the relevant ADRs, and the `codebase-design` vocabulary. Ask
it to explore organically and report where it feels friction:

- Where does understanding one concept mean bouncing between many small
  modules?
- Where is a module **shallow**: an interface nearly as complex as its
  implementation?
- Where were pure functions extracted for testability while the real bugs hide
  in how they are called (no **locality**)?
- Where do tightly coupled modules leak across their seams?
- Which code is untested, or hard to test through its current interface?

For every suspected shallow module, apply the **deletion test**: would
deleting it concentrate complexity, or only move it? Concentrates is the
signal.

Classify each candidate's dependencies with the categories in
[DEEPENING.md](../codebase-design/DEEPENING.md), because the category decides
how the deepened module is tested.

Completion criterion: every candidate has files, the friction observed, the
deletion test result, and a dependency category. Discard candidates that
fail the test.

## Write the report

Write a self-contained HTML file to
`<home-repo>/.scratch/visuals/architecture-review-<project>-<date>/report.html`.
Open it for the developer and give the absolute path. Follow
[HTML-REPORT.md](HTML-REPORT.md) for the scaffold, card format, diagram
patterns, and tone.

Each candidate is a card with: files, problem, solution, wins in glossary
terms, a before and after diagram, and a recommendation strength (`Strong`,
`Worth exploring`, `Speculative`). End with a **Top recommendation**.

Use the domain glossary for the domain and the `codebase-design` glossary for
the architecture: "the Order intake module", not "the OrderService".

**ADR conflicts.** Surface a candidate that contradicts an ADR only when the
friction is real enough to justify reopening it, and mark it on the card:
"contradicts ADR-0007, but worth reopening because ...". Skip refactors an
ADR merely forbids in theory.

Do not propose interfaces yet. After the file is written, ask which
candidates the developer wants to explore, and stop and wait.

Completion criterion: the report exists at the stated path, every candidate
card has a before and after diagram, and the developer has the path.

## Work through the chosen candidate

Call the Skill tool with `"domain-modeling"`. Then walk the decision tree
with the developer, one question at a time, each with your recommended
answer: constraints, dependencies, the shape of the deepened module, what
sits behind the seam, and which tests survive.

Record outcomes inline as decisions settle:

- A deepened module named after a concept missing from the glossary: add the
  term to `<project-root>/GLOSSARY.md`.
- A fuzzy term sharpened in conversation: update the glossary on the spot.
- A candidate rejected for a load-bearing reason: offer an ADR, so future
  reviews do not suggest it again. Offer only when a future explorer would
  need the reason; skip ephemeral reasons ("not now") and self-evident ones.
- Alternative interfaces wanted: call the Skill tool with
  `"codebase-design"` and use its design-it-twice pattern.

Completion criterion: the chosen candidate has an agreed module shape, seam
placement, and test approach, and every recorded decision is in the glossary
or an ADR.

## Close

Summarize the agreed design and the declined candidates with reasons.
Recommend `workflow-01-shared-understanding-with-docs` to plan the refactor
as tickets, or `workflow-02-to-spec` when the design is already settled. Do
not start implementing. Suggest a Conventional Commit message for any
glossary or ADR changes, and do not commit automatically.
