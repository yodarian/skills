---
name: workflow-02-to-spec
description: Turn a confirmed shared understanding into an implementation-ready specification without reopening the interview.
metadata:
  credits:
    skill: to-spec
    author: Matt Pocock
    organisation: Matt Pocock
    url: "https://github.com/mattpocock/skills/blob/main/skills/engineering/to-spec/SKILL.md"
disable-model-invocation: true
---

# Workflow 02: To Spec

Turn the confirmed result of `shared-understanding` into a durable
specification. Synthesize what is already known. Do not restart the
interview, invent unresolved product decisions, or begin implementation.

## Check the handoff

Read the saved statement of intent at
`<home-repo>/.scratch/<projectname>/<slug>/intent.md`, resolved glossary terms, relevant ADRs,
questionnaires, and questionnaire answers. Inspect the repository enough to
understand current behavior, existing seams, conventions, and testing prior
art.

If any question is marked `⛔ blocked`, stop and report that the specification
must wait for the missing answers. Recommend
`create-questionnaires` when the questions have not yet been handed off.

For each `🟡` open assumption, record:

- the current assumption
- what behavior could change when it is answered
- the extension seam that isolates that change

When an unanswered rule may change whether an action is allowed, preserve a
focused domain policy or rule object rather than spreading the assumption
through application callers.

Completion criterion: the handoff is either unblocked, with every open
assumption and its seam visible, or the skill has stopped with the blocking
questions named.

## Establish the test seam

Find the highest existing seam through which the feature can be verified.
Prefer one existing seam over several new ones. If a new seam is required,
propose the narrowest interface that keeps external behavior testable.

Record the primary seam and its observable behavior in the specification.
Only stop for developer input when the seam depends on a genuinely unresolved
product or architectural decision. A confirmed intent normally makes the
resulting specification confirmed, so do not add a separate spec-approval gate.

Completion criterion: the specification records the primary test seam and
observable behavior, or the skill has stopped with the blocking decision named.

## Write the specification

Read [SPEC-FORMAT.md](./SPEC-FORMAT.md), then write the spec to:

```text
<home-repo>/.scratch/<projectname>/<slug>/spec.md
```

Specifications produced by this workflow are working handoffs, not durable
project documentation. They belong under the Home Repo's `.scratch/`
directory, alongside the confirmed intent.

The specification must cover:

- the problem from the user's or actor's perspective
- the proposed outcome and user stories
- confirmed implementation decisions and module interfaces
- the confirmed test seam and observable behavior
- testing decisions and relevant repository prior art
- non-goals and explicit out-of-scope work
- open assumptions, their extension seams, and how answers may change them
- further notes needed by the implementer

Describe interfaces and behavior without locking the spec to incidental file
paths or code snippets. Include a snippet only when it expresses a decision
more precisely than prose, such as a state machine or schema.

Completion criterion: every confirmed success criterion, constraint, non-goal,
implementation decision, and testing decision from the shared understanding
appears in the spec, and no unresolved decision is presented as settled.

## Report the handoff

Report the specification path and the next suitable implementation skill.
State any assumptions that remain open and the seam that contains each one.
When the specification is confirmed and unblocked, recommend
`workflow-03-to-tickets`. Do not modify production code or create
implementation tickets automatically.
