---
name: workflow-03-to-tickets
description: Break a confirmed specification into small, dependency-aware vertical-slice tickets and write them as local Markdown files.
metadata:
  credits:
    - skill: planning-and-task-breakdown
      author: Addy Osmani
      organisation: Addy Osmani
      url: "https://github.com/addyosmani/agent-skills/blob/main/skills/planning-and-task-breakdown/SKILL.md"
    - skill: to-tickets
      author: Matt Pocock
      organisation: Matt Pocock
      url: "https://github.com/mattpocock/skills/blob/main/skills/engineering/to-tickets/SKILL.md"
disable-model-invocation: true
---

# Workflow 03: To Tickets

Turn a confirmed specification into small, independently verifiable tickets.
The output is a local handoff for implementation, not production code and not
a replacement for the specification.

## Check the handoff

Read the confirmed spec, relevant glossary terms, ADRs, questionnaire answers,
and repository instructions. If the spec is missing or still contains
blocking questions, stop and report what must be resolved first.

Inspect enough of the codebase to identify current seams, dependencies,
conventions, and test patterns. Use the project's domain vocabulary in ticket
titles and descriptions.

Completion criterion: the source spec is confirmed, unblocked, and its
implementation constraints and test expectations are understood.

## Slice the work

Break the work into tracer-bullet tickets. Each ticket must deliver a narrow
but complete path through the behavior it owns and be verifiable in one
focused session.

Prefer vertical slices over horizontal layer work:

- A slice can be demonstrated or verified on its own.
- A slice leaves the system in a working state.
- A slice has explicit acceptance criteria and verification.
- A slice is small enough for one fresh agent context.

Use a wide-refactor sequence only for one mechanical change whose blast radius
prevents green vertical slices. Sequence it as expand, migrate in bounded
batches, then contract.

For each ticket, define:

- a short, behavior-focused title
- what the user or actor can do afterward
- acceptance criteria
- verification steps
- blockers
- scope estimate

Break a ticket down further when it spans independent subsystems, needs more
than one focused session, has more than three acceptance criteria, or contains
an "and" in its title.

Completion criterion: every ticket is a complete, verifiable slice and no
ticket is larger than the repository can reasonably implement in one focused
session.

## Split for review

Run a second pass over the vertical slices. A ticket is a **review slice**:
the smallest change that answers one reviewer question while leaving the
system verifiable.

Split a ticket when any of these apply:

- its title contains "and"
- it changes more than one observable behavior
- it introduces more than one domain decision
- it needs unrelated test strategies
- it combines a refactor with a behavior change
- it has more than three acceptance criteria
- a reviewer would need multiple explanations to understand the diff

Each review slice should have:

- one behavior or one enabling seam
- one primary domain concept
- one focused verification command or test group
- no more than three acceptance criteria
- an explicit statement of what neighboring work is excluded

Keep the slices vertical. Split behavior changes into additive, green steps
when necessary, such as introducing a policy, connecting one behavior path,
and then adding the next rule. Do not split by technical layer merely to make
the ticket smaller.

Add these fields to the proposed breakdown and each ticket:

```text
**Review question:** <what one thing can the reviewer verify?>
**Expected diff shape:** <one policy, one behavior path, or one test seam>
**Not included:** <neighboring work deliberately excluded>
```

Completion criterion: every ticket is small enough to review in one focused
pass, and each ticket has one review question, one diff shape, and explicit
exclusions.

## Map dependencies

Give every ticket its direct blocking edges. A ticket with no blockers must be
startable immediately. Order tickets with foundations and high-risk work
first, followed by the slices that depend on them.

Do not add a dependency merely because two tickets touch related code. A
dependency means the earlier ticket must complete before the later ticket can
start.

Add checkpoints after meaningful groups of tickets. A checkpoint states what
must be green before the next group begins.

Completion criterion: every dependency is justified, blockers precede the
tickets they gate, and parallel work is visible where safe.

## Review the breakdown

Present the proposed tickets before writing files:

```text
### 01: <ticket title>

**Blocked by:** None
**What it delivers:** <complete behavior>

### 02: <ticket title>

**Blocked by:** 01
**What it delivers:** <complete behavior>
```

Ask the developer:

- Is the granularity right, or is any ticket too coarse or too fine?
- Can each ticket be reviewed from its one review question?
- Are the blocking edges real and complete?
- Should any ticket be merged or split?

Wait for explicit approval. Apply corrections and present the revised
breakdown again when needed.

Completion criterion: the developer has approved the ticket boundaries and
blocking edges.

## Write the tickets

Read [TICKET-FORMAT.md](./TICKET-FORMAT.md), then write one file per approved
ticket, numbered from `01` in dependency order:

```text
<home-repo>/.scratch/<projectname>/<slug>/issues/01-<ticket-slug>.md
```

Use the same `<projectname>/<slug>` folder as the source spec, so the intent,
spec, and tickets for one topic live together. Do not invent a second slug for
the tickets.

Create the `issues/` directory only after the breakdown is approved. Do not overwrite
existing ticket files for another piece of work. If the target directory
contains unfinished tickets for a different breakdown, stop and ask where the
new tickets belong.

Avoid incidental file paths and code snippets in tickets. Describe behavior,
acceptance, verification, and dependency edges. Include a path only when the
spec explicitly makes that path part of the contract.

Completion criterion: each approved ticket has exactly one file, every file
uses the template, and the files preserve the approved order and blockers.

## Report the handoff

Report the output directory, the ticket files, the dependency order, and any
safe parallelization opportunities. Recommend `workflow-04-implement` as the
next action. Do not modify production code or close, publish, or alter
external issues.
