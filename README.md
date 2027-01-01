<p>
  <center>
    <picture>
      <img alt="Skills" src="images/human-in-the-loop_logo.png" width="369">
    </picture>
  </center>
</p>

# Human in the Loop

Agent skills for developers and engineers who want better tools without giving
up their judgement.

Agent workflows can make software development faster, but speed alone does not
produce good software. These skills keep the human involved in the important
decisions: what problem to solve, how the codebase should change, and whether
the result is good enough.

They work with different agent harnesses and provide a workflow that can be
followed from an unclear idea through implementation and review.
Quality of Life skills extend that workflow by reducing friction around
everyday agent-assisted work.

This project is also a way to learn how to work effectively with agents while
improving the experience for the people who use them.

Make them your own. Improve them as you learn what helps.

## Installation

These skills are distributed as ordinary folders. Choose the skills you need
for a project and copy those folders into the project's `.github/skills/`
directory:

```bash
git clone git@github.com:yodarian/skills.git
mkdir -p path/to/project/.github/skills
cp -R skills/fka-grill skills/fka-workflow path/to/project/.github/skills/
```

The workflow skills are designed to work together, but you can install only
the skills that fit your project. Keep this repository as the canonical source
and copy updates into the projects that use them.

### Interactive install

To link skills into a project without copying them, clone this repository,
change into the project's root folder, and run the script by its path:

```bash
cd path/to/project
path/to/skills/scripts/install-skills.sh
```

The script lists every skill, grouped by bucket, with **Select All** at the
top and a checkbox on each bucket header. Move with the arrow keys (or
`j`/`k`), toggle with Space, continue with Enter, and cancel with `q`. It then
asks whether to install into `.agents/skills`, `.claude/skills`, or both.

- **Experiments** are never selected by Select All, so pick them one by one.
- **Installed skills start checked.** Unchecking one removes it (after you
  confirm), and links to skills that no longer exist in this checkout are
  cleaned up.
- **npx-installed skills are left alone.** Anything listed in the project's
  `skills-lock.json` is never overwritten or removed, and neither is a real
  folder this script did not create.
- **Symlinks by default.** Each skill links to this checkout, so a `git pull`
  here updates every linked project. The links are absolute paths, so the
  script suggests adding the target folders to the project's `.gitignore`.

Options for scripting or other needs:

| Option                          | Effect                                                                                  |
| ------------------------------- | --------------------------------------------------------------------------------------- |
| `--all`                         | Skip the list and install every skill except experiments. Only stale links are removed. |
| `--copy`                        | Copy the skill folders instead of linking them. Re-run to update the copies.            |
| `--target agents\|claude\|both` | Choose the destination without being asked. Without a terminal the default is `agents`. |

### Updating

Pull the latest changes into the canonical checkout, then copy any changed
skill folders into the projects that use them:

```bash
git pull
cp -R skills/<skill-name> path/to/project/.github/skills/
```

Run the install script again from each project after adding, removing, or
renaming skills in this checkout.

## Why These Skills Exist

I am building these skills while learning how to work effectively with
software agents. Each skill captures a workflow, question, or feedback loop
that helps me collaborate with an agent without handing over engineering
judgement.

The goal is to improve the experience on both sides of the collaboration. A
developer should be able to express intent, make decisions, and stay oriented.
An agent should receive the context and boundaries it needs to produce useful
work. Human in the Loop means keeping that collaboration deliberate rather
than treating automation as a replacement for judgement.

These skills are experiments as much as they are tools. They will evolve
through use, reflection, and a better understanding of what makes agent-assisted
development work well.

## Reference

These split on one axis: who can invoke them. **User-invoked** skills are reachable only when you type them (e.g. `/grill-me`); their job is to orchestrate. **Model-invoked** skills can be invoked by you _or_ reached for automatically by the agent when the task fits; they hold the reusable discipline. A user-invoked skill may invoke model-invoked skills, but never another user-invoked one.

### Engineering

Skills I use daily for code work.

**User-invoked**

- **[shared-understanding](./skills/engineering/shared-understanding/SKILL.md)**:
  Reach shared understanding one question at a time, with numeric confidence and a saved intent, before planning or
  implementation.
- **[workflow-01-shared-understanding-with-docs](./skills/engineering/workflow-01-shared-understanding-with-docs/SKILL.md)**:
  Run the interview while recording glossary terms and durable design
  decisions.
- **[workflow-02-to-spec](./skills/engineering/workflow-02-to-spec/SKILL.md)**:
  Turn confirmed shared understanding into an implementation-ready
  specification.
- **[workflow-03-to-tickets](./skills/engineering/workflow-03-to-tickets/SKILL.md)**:
  Break a specification into small dependency-aware tickets.
- **[workflow-04-implement](./skills/engineering/workflow-04-implement/SKILL.md)**:
  Implement approved tickets one at a time with TDD and review.
- **[workflow-05-improve](./skills/engineering/workflow-05-improve/SKILL.md)**:
  Review a finished session and improve skills, checks, and docs.
- **[create-questionnaires](./skills/engineering/create-questionnaires/SKILL.md)**:
  Classify open questions and create developer/research and stakeholder
  handoffs.
- **[architecture-review](./skills/engineering/architecture-review/SKILL.md)**:
  Find PHP deepening opportunities and report them as visual HTML.

**Model-invoked**

- **[domain-modeling](./skills/engineering/domain-modeling/SKILL.md)**: Sharpen
  terminology and record durable design decisions.
- **[codebase-design](./skills/engineering/codebase-design/SKILL.md)**: Design
  deep PHP modules with deliberate seams and testable interfaces.
- **[test-driven-development](./skills/engineering/test-driven-development/SKILL.md)**:
  Build features and fix bugs test-first, with PHP examples.
- **[code-review](./skills/engineering/code-review/SKILL.md)**: Review focused
  changes since a fixed point on Standards and Spec axes.

### Quality of Life

Focused maintenance, refactoring, testing, and repository support.

**User-invoked**

- **[readme-maintenance](./skills/quality-of-life/readme-maintenance/SKILL.md)**:
  Create or refresh an accurate project README.
- **[show-me](./skills/quality-of-life/show-me/SKILL.md)**: Explain a topic with
  focused visual artifacts.
- **[to-glossary](./skills/quality-of-life/to-glossary/SKILL.md)**: Turn
  conversation terms into reviewed glossary entries.
- **[unslop](./skills/quality-of-life/unslop/SKILL.md)**: Remove AI tells from
  human-facing writing.
- **[wtf](./skills/quality-of-life/wtf/SKILL.md)**: Restate the last output in
  plain language.

### Productivity

General productivity tools, including support for maintaining this repository.

**User-invoked**

- **[blast-radius](./skills/productivity/blast-radius/SKILL.md)**: Assess
  merge danger and affected surfaces beyond a change's visible diff.
- **[handover](./skills/productivity/handover/SKILL.md)**: Write a handover
  document for the next agent session.
- **[reviewable-history](./skills/productivity/reviewable-history/SKILL.md)**:
  Rewrite branch commits into reviewable slices.
- **[skill-authoring](./skills/productivity/skill-authoring/SKILL.md)**: Create
  or change skills without losing repository conventions.
- **[tdr-candidate-analysis](./skills/productivity/tdr-candidate-analysis/SKILL.md)**:
  Identify candidates for technical debt reports.
- **[what-now](./skills/productivity/what-now/SKILL.md)**: Recommend the next
  skill or workflow step.

**Model-invoked**

- **[writing-for-agents](./skills/productivity/writing-for-agents/SKILL.md)**:
  Write documents that agents consume.
- **[fixing-phpstan-errors](./skills/productivity/fixing-phpstan-errors/SKILL.md)**:
  Fix PHPStan findings until the analysis is clean.

## Credits

This repository is inspired by:

- [Matt Pocock's skills](https://github.com/mattpocock/skills/tree/main),
  especially its approach to composing focused engineering workflows.
- [Addy Osmani's agent skills](https://github.com/addyosmani/agent-skills/tree/main),
  especially its interview and task-breakdown patterns.
- [pstack](https://github.com/cursor/plugins/tree/main/pstack) by
  Poteto (Lauren), especially its approach to structured work across
  sessions.

The skills in this repository are original implementations adapted to the
Human in the Loop workflow.
