# Human in the Loop Skills

Language for the skills in this repository: how they are organized, who starts
them, and the workflow they support. Entry shape follows
[GLOSSARY-FORMAT.md](./skills/engineering/domain-modeling/GLOSSARY-FORMAT.md).

## Skill

**Definition:** A folder with a `SKILL.md` (and optional reference files) that gives an agent a repeatable procedure for one job.

**Excludes:** An `AGENTS.md`, which holds standing instructions rather than a procedure.

**Example:** `skills/engineering/test-driven-development/` holds `SKILL.md`, `tests.md` and `mocking.md`.

**Related:** Bucket, User-invoked skill, Model-invoked skill

## Bucket

**Definition:** A folder under `skills/` that groups skills by purpose: `engineering`, `quality-of-life`, `productivity`, or `experiments`.

**Includes:** Its own `README.md` listing every skill (promoted buckets only).

**Example:** `wtf` lives in the `quality-of-life` bucket.

**Related:** Promoted bucket, Experiment

## Promoted bucket

**Definition:** A bucket whose skills are part of the maintained set: `engineering`, `quality-of-life`, and `productivity`.

**Includes:** A bucket `README.md`, an entry in the top-level `README.md`, and a docs page per skill.

**Excludes:** `experiments`, which has none of these.

**Related:** Bucket, Docs page, Experiment

## Experiment

**Definition:** A skill in the `experiments` bucket that is exploratory and not promoted.

**Excludes:** A promoted skill. It gets no docs page, no top-level `README.md` entry, and the bucket has no `README.md`.

**Example:** `waldofy`.

**Related:** Promoted bucket

## User-invoked skill

**Definition:** A skill only the human can start, because choosing it is itself a workflow decision.

**Includes:** `disable-model-invocation: true` in the frontmatter and `policy.allow_implicit_invocation: false` in `agents/openai.yaml`.

**Excludes:** A model-invoked skill.

**Example:** `workflow-02-to-spec`.

**Related:** Model-invoked skill, Skill dependency

## Model-invoked skill

**Definition:** A skill the agent may select on its own when the task matches, and the human may also start explicitly.

**Example:** `test-driven-development`.

**Related:** User-invoked skill, Skill dependency

## Skill dependency

**Definition:** A skill that another skill calls through the Skill tool.

**Excludes:** A markdown link or a slash command mentioned in prose, which does not perform a call.

**Example:** A user-invoked skill can call `domain-modeling`, but cannot call another user-invoked skill. It tells the user to start that one instead.

**Related:** User-invoked skill, Model-invoked skill

## Workflow

**Definition:** The numbered chain of user-invoked skills that carries work from an unclear idea to reviewed code: `workflow-01-shared-understanding-with-docs`, `workflow-02-to-spec`, `workflow-03-to-tickets`, `workflow-04-implement`, `workflow-05-improve`.

**Excludes:** Quality-of-life skills, which support the workflow but are not steps in it.

**Related:** Shared understanding, Specification, Ticket

## Shared understanding

**Definition:** The confirmed agreement between developer and agent about what problem is being solved, reached by an interview one question at a time.

**Example:** The output of `workflow-01` that `workflow-02` turns into a specification without reopening the interview.

**Related:** Workflow, Specification

## Specification

**Definition:** An implementation-ready description of the work, derived from a confirmed shared understanding.

**Related:** Shared understanding, Ticket

## Ticket

**Definition:** A small, dependency-aware, vertical-slice unit of work written as a local Markdown file under `<home-repo>/.scratch/<projectname>/<slug>/issues/`, next to the spec it implements.

**Includes:** Blocking edges to other tickets and enough detail to implement and review it in isolation.

**Excludes:** A Triage role label on a tracker issue.

**Related:** Vertical slice, Review slice, Specification

## Vertical slice

**Definition:** A ticket that delivers one narrow, end-to-end behavior through every layer it touches (a tracer bullet), instead of one layer of a larger change.

**Excludes:** Horizontal layer work, such as "all repositories first".

**Related:** Ticket, Review slice

## Review slice

**Definition:** A vertical slice sized so a reviewer can judge the diff in one sitting.

**Related:** Vertical slice, Ticket

## Triage role

**Definition:** One of five canonical labels applied to an issue during triage: `needs-triage`, `needs-info`, `ready-for-agent`, `ready-for-human`, `wontfix`.

**Includes:** The mapping in `docs/agents/triage-labels.md`, used unchanged.

**Related:** Ticket

## Home repo

**Definition:** The repository that spans all projects. It holds durable per-project documentation and working files, while skills are developed in this repository.

**Includes:** `docs/<project>/adr/`, specs under `docs/<project>/`, and `.scratch/`. Each project's `GLOSSARY.md` stays in that project's own root.

**Excludes:** The installed copy of skills under `.agents/skills`, which is a harness copy and not the source of truth.

**Related:** Scratch

## Scratch

**Definition:** Disposable working files in `<home-repo>/.scratch/`: tickets, visuals, research, handovers.

**Excludes:** Project documentation.

**Example:** `.scratch/handovers/<slug>-<date-time>.md`.

**Related:** Home repo, Handover

## Docs page

**Definition:** The human-facing page for a promoted skill at `docs/<bucket>/<skill>.md`, with the sections What it does, When to reach for it, Common questions, and It's working if.

**Excludes:** The `SKILL.md`, which is written for the agent.

**Related:** Promoted bucket

## Credits

**Definition:** Attribution for the skills that inspired an original skill, kept in a `CREDITS.md` beside it and in the `metadata.credits` frontmatter.

**Related:** Skill

## Glossary

**Definition:** A project's file of canonical domain terms, one entry per concept, kept at `GLOSSARY.md` in the project's root folder.

**Excludes:** Implementation notes, task descriptions, and unresolved speculation.

**Related:** ADR

## ADR

**Definition:** A short record of a durable decision that is expensive to change, would surprise a future maintainer without context, and chose between real alternatives.

**Related:** Glossary

## Handover

**Definition:** A document that carries the current conversation's state into a fresh session, ending with a starter prompt.

**Excludes:** The harness's own compaction or checkpoints.

**Related:** Scratch

## Blast radius

**Definition:** How much can break if a change is wrong, together with how hard it is to undo, judged before merging.

**Includes:** One-way doors (costly to reverse) and two-way doors (cheap to reverse).

**Related:** Skill

## Deep module

**Definition:** A module with a lot of behavior behind a small interface, placed at a deliberate seam and testable through that interface.

**Excludes:** A shallow module whose interface is nearly as complex as its implementation.

**Related:** Seam

## Seam

**Definition:** A place where behavior can change without editing in that place; the location where a module's interface lives.

**Excludes:** "Boundary", which is overloaded with DDD's bounded context.

**Related:** Deep module

## Relationships

- A **Bucket** holds many **Skills**
- A **Promoted bucket** requires a **Docs page** and README entries for each **Skill**
- An **Experiment** is a **Skill** in a non-promoted **Bucket**
- A **Skill** is either a **User-invoked skill** or a **Model-invoked skill**
- A **User-invoked skill** may call **Model-invoked skills** through a **Skill dependency**, never another **User-invoked skill**
- A **Workflow** is a chain of **User-invoked skills**
- A **Specification** is split into many **Tickets**, each a **Vertical slice**
- The **Home repo** holds **ADRs** and **Scratch** files; each project root holds its **Glossary**

## Flagged ambiguities

- "ticket" and "issue" were used interchangeably. Resolved: a **Ticket** is a local Markdown unit of work produced by `workflow-03`; "issue" is reserved for items in an external tracker, which carry a **Triage role**.
- "workflow skill" could mean any engineering skill. Resolved: only the five numbered `workflow-0N` skills form the **Workflow**.
- "boundary" and "seam" were mixed. Resolved: say **Seam**.
- "compact" or "checkpoint" for saving a conversation clashed with harness features. Resolved: **Handover**.
