---
name: workflow-01-shared-understanding-with-docs
description: Interview the developer one question at a time while recording resolved terminology and durable architectural decisions.
metadata:
  credits:
    skill: grill-with-docs
    author: Matt Pocock
    organisation: Matt Pocock
    url: "https://github.com/mattpocock/skills/blob/main/skills/engineering/grill-with-docs/SKILL.md"
disable-model-invocation: true
---

# Workflow 01: Shared Understanding With Docs

Use the interview together with the documentation workflow. This is the
deliberate entry point when the shared understanding should also update the
project's glossary and record qualifying architectural decisions.

Call the Skill tool separately for both dependencies, in order:

1. Call `"shared-understanding"` to conduct the interview in rounds of
   questions with recommended answers.
2. Call `"domain-modeling"` with the confirmed shared understanding and the
   interview's resolved terms to update the glossary and create ADRs where
   they qualify.

Before the interview, identify the target project root separately from the
Home Repo. For a new project coordinated by the Home Repo, the project root is
normally a sibling checkout. The glossary belongs at
`<project-root>/GLOSSARY.md`, while ADRs belong at
`<home-repo>/docs/<projectname>/adr/`.

The developer remains the decision-maker. The combined workflow is complete
only after the developer confirms the shared understanding, and the
domain-modeling work has reported what it recorded or intentionally left
unrecorded. When no blocking questions remain, hand the result to
`workflow-02-to-spec`; otherwise hand unresolved questions to
`create-questionnaires`.
