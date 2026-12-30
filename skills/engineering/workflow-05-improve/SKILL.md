---
name: workflow-05-improve
description: Review a finished agent session, ticket set, or workflow run, then propose improvements to the agent's environment (skills, AGENTS.md, checks, standards, tooling, and docs). Final workflow step.
metadata:
  credits:
    skill: retro
    author: Matt Pocock
    organisation: Matt Pocock
    url: "https://github.com/mattpocock/skills/blob/main/skills/engineering/retro/SKILL.md"
disable-model-invocation: true
---

# Workflow 05: Improve

Review how the work went and propose changes to the agent's **environment**
so the next run goes better. The environment is everything the agent reads or
runs besides the task itself: skills, `AGENTS.md`, coding standards, docs,
automated checks, and tooling.

The developer decides which findings become changes. Propose first, edit
only what the developer approves.

## Where each fix belongs

Workflows often run from the Home Repo against another project. Route every
finding to the repository that owns the fix:

| Finding is about                                      | Change goes in                                                                                                                                    |
| ----------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------- |
| A skill (workflow, instructions, references, credits) | The **skills repository**, even when the session ran against a different project. Find its path in the Home Repo's `AGENTS.md` under Other Repos. |
| Project instructions, standards, checks, tooling      | The **target project** the session worked on.                                                                                                     |
| The project's glossary                                | `GLOSSARY.md` in the **target project's** root.                                                                                                   |
| Other durable project knowledge (ADRs, specs)         | The Home Repo's `docs/<project>/`.                                                                                                                |
| Cross-project working agreements                      | The Home Repo's `AGENTS.md`.                                                                                                                      |

Never edit an installed copy of a skill (`.agents/skills`, `.github/skills`,
`~/.claude/skills`). It is overwritten on the next install or sync. Edit the
source in the skills repository and let the developer re-sync.

## Gather the evidence

Read primary sources for the session the developer names. Default to the
current session.

- the conversation or session log
- the spec, questionnaires, and tickets under the Home Repo
- the commits and diffs the session produced
- the review findings and which of them the developer accepted or rejected
- the project's own check commands and CI workflow

Call the Skill tool with `"writing-for-agents"` for the style guide that
governs every steering file you propose to change.

Completion criterion: you can name where the session stalled, backtracked, or
produced a rejected result, and each is traced to a primary source.

## Find candidates

Walk every category below. Record a finding only when the evidence shows the
friction; a category with no evidence gets no finding.

- **Workflow**: did a workflow skill skip a step, run steps in the wrong
  order, ask too much or too little, or leave the developer unsure what to do
  next? _Use when_ the developer corrected or interrupted the agent.
- **Skills**: did a skill give wrong, vague, or missing guidance? Should a
  recurring manual instruction become a new skill, or should an existing
  skill be split or merged? _Use when_ the agent deviated from a skill or the
  developer repeated an instruction.
- **Navigation**: did the agent take long to find the right files? Would a
  pointer in `AGENTS.md` or a doc help? _Use when_ locating information
  dominated the session.
- **Automated checks**: could a deterministic check have caught a mistake?
  Read the repository's own check commands and CI first (for PHP: PHPUnit,
  PHPStan, PHP CS Fixer, Rector, Composer scripts). A check that exists but
  is unwired or broken is the finding. _Use when_ the agent made a mistake a
  tool could catch, or the repository has no guardrail at all.
- **Coding standards**: should the reviewer be given a new rule, or an
  existing rule removed or clarified? Classify first. A **mechanical**
  violation (a banned call, an import shape, a file location) gets a
  deterministic check. Only **judgement calls** become written standards.
  _Use when_ review missed a mistake.
- **AGENTS.md**: is any instruction better placed in a skill, a standard, or
  a check? _Use when_ the file is large, in the repository or in the user's
  global scope.
- **Tool economy**: did the agent make expensive tool calls or use
  token-heavy tooling that could be streamlined? _Use when_ a call returned
  far more than the task needed.
- **No-ops**: which steering instructions change nothing about the agent's
  behavior? _Use when_ the steering files are large.
- **Information access**: was a crucial fact unavailable, such as logs,
  database state, or a third-party service? _Use when_ the agent guessed or
  asked for something it could have read.

Completion criterion: every category was considered, and each finding cites
its evidence and names the repository that owns the fix.

## Present the findings

List findings in order of severity, most costly friction first. For each:

```text
**<number>. <short title>** (<category>)
Evidence: <what happened, where in the session or diff>
Proposed change: <exact file and the change>
Owner repository: <skills repository, target project, or Home Repo>
Cost: <small | medium | large>
```

Group findings by owner repository so the developer sees which repository
each approval touches. Then ask which findings to apply. Stop and wait for the
answer.

## Apply the approved changes

For each approved finding:

1. Open the owner repository's `AGENTS.md` and follow its contract. For a
   skill change this includes the invocation rules, README entries, docs
   pages, and verification checklist of the skills repository.
2. Make the smallest edit that removes the friction. Prefer a deterministic
   check over a written rule, and a pointer over duplicated content.
3. Re-read the changed file and confirm it says one thing in one place.

A change that adds, renames, or materially restructures a skill is large.
Tell the developer to run `skill-authoring` for it instead of improvising the
change here.

Completion criterion: every approved finding is applied in its owner
repository, or explicitly deferred by the developer.

## Close

Report what changed, per repository, and anything deferred. For each
repository that changed, suggest one Conventional Commit message using that
repository's `AGENTS.md` format. Do not commit automatically. If the skills
repository changed, remind the developer to re-sync the installed copies.

## Reference

### Implementation versus review

Implementation carries the most context pressure: exploration, writing code,
and debugging. Review carries the least, because it receives a diff. Put
standards enforcement on the reviewer and checks, and keep implementation
instructions short.

### Where steering lives

- `AGENTS.md` is loaded every turn. Keep it to navigation pointers and
  working agreements that apply everywhere.
- Coding standards are read during review, not implementation.
- Docs are reference material reached through a pointer.
- Skills carry procedures. Their descriptions are always loaded, so each
  earns its words.
