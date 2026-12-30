---
name: handover
description: Write the current conversation into a handover document so a fresh agent session can continue the work.
argument-hint: "What will the next session be used for?"
metadata:
  credits:
    skill: handoff
    author: Matt Pocock
    organisation: Matt Pocock
    url: "https://github.com/mattpocock/skills/blob/main/skills/productivity/handoff/SKILL.md"
disable-model-invocation: true
---

# Handover

Capture what a fresh agent needs to continue this work, and nothing it can
read elsewhere. The document replaces the conversation, so it must stand on
its own and stay small.

If the developer passed arguments, treat them as the focus of the next
session and tailor the document to it. Otherwise ask nothing and cover the
current work.

## Gather

Review the conversation and the working state before writing:

- the goal and the developer's stated constraints
- decisions made, with the reason, and options rejected
- what is done, what is in progress, what is not started
- open questions and anything blocked
- dead ends: what was tried and failed, so the next agent does not repeat it
- the repositories involved and their working state (check with `git status`
  and `git branch --show-current`; do not rely on memory)

Completion criterion: you can state the goal, the current state, and the
next step in three sentences.

## Link, do not copy

Reference existing artifacts by path or URL instead of restating them: specs,
tickets, ADRs, glossary, questionnaires, commits, diffs, pull requests,
issues. If knowledge lives only in the conversation and is durable (a term, a
decision), say that it still needs recording, and name the skill that records
it (`to-glossary` or `domain-modeling`).

## Write the document

Save it to `<home-repo>/.scratch/handovers/<slug>-<YYYY-MM-DD-HHMM>.md`.
Scratch files stay out of version control and are disposable.

Use this shape:

```markdown
# Handover: <short title>

**Written:** <date and time>

Every statement below was true at the time of writing. State may have moved
on. Before acting, check branches, pull requests, issues, and the working
tree.

## Goal

<What this work is for, and what done looks like.>

## Next session focus

<From the arguments, or the obvious next step.>

## State

- **Done:** ...
- **In progress:** ...
- **Not started:** ...
- **Blocked or open:** ...

## Decisions and dead ends

- <Decision>: <reason>. Rejected: <option>, because <reason>.
- <What was tried and failed, and why>

## Repositories

- <repo path>: branch <name>, <clean | uncommitted changes in ...>

## Artifacts

- <path or URL>: <what it holds>

## Suggested skills

- `<skill>`: <when to call it>

## Verify first

- <Concrete checks the next agent runs before trusting this document>
```

Put each fact in one section only. In "Suggested skills", name the skills the
next agent should call the Skill tool for, chosen from what the work still
needs, for example `workflow-04-implement` or `code-review`.

## Redact

Remove API keys, tokens, passwords, connection strings, and personal data.
Replace each with a placeholder that names what it was, such as
`<database password>`. Check the whole file once more before finishing.

## Finish

Give the developer the absolute path and a short starter prompt to paste into
the new session, for example: "Read `<path>` and continue. Verify the state
first." Do not paste the whole document.

Completion criterion: the file exists at the stated path, is dated, carries
the staleness warning, links artifacts instead of copying them, and contains
no secrets.
