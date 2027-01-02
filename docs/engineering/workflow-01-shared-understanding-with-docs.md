## What it does

`workflow-01-shared-understanding-with-docs` runs `shared-understanding` for the
interview in rounds of questions, then calls
`domain-modeling` to update the glossary and capture qualifying architectural
decisions.

## When to reach for it

Invoke this user-started skill when shared understanding and durable project
documentation need to develop together.

Use `shared-understanding` instead when the interview should produce only a confirmed
shared understanding.

Resolve the target project root separately from the Home Repo before starting.
Write the glossary at
`<project-root>/GLOSSARY.md`, and write ADRs under
`<home-repo>/docs/<projectname>/adr/`.

## Prerequisites

The target repository and its project instructions should be available. Any
existing glossary and ADR conventions should be readable before the workflow
starts.

## Common questions

**Does this ask questions in batches?**

Yes, in rounds. Each round holds the questions that do not depend on each
other, each with a recommended answer.

**What does it document?**

Resolved domain terminology goes into the project's glossary. Architectural
decisions are recorded as ADRs only when they are durable, surprising, and
based on a meaningful trade-off.

## It's working if

- Both `shared-understanding` and `domain-modeling` are invoked explicitly.
- The developer answers rounds of numbered questions with recommended answers.
- Glossary updates and qualifying ADRs are made as decisions become clear.
- The developer confirms the shared understanding before `domain-modeling` runs.
- The documentation workflow reports what it recorded or left unrecorded.

## Where it fits

This is the documented variant of the engineering interview. Its confirmed
shared understanding can be handed to a planning or specification skill after the workflow
completes.
