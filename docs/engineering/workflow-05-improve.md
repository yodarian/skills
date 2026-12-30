## What it does

`workflow-05-improve` reviews a finished session, ticket set, or workflow run
and proposes improvements to the agent's environment: skills, `AGENTS.md`,
coding standards, automated checks, tooling, and docs.

It proposes first. Nothing changes until the developer approves specific
findings.

## When to reach for it

Invoke it as the final workflow step, after `workflow-04-implement` has
finished the tickets. It also works after any session where the agent
stumbled, you repeated yourself, or review missed something.

## Where fixes land

Every finding names the repository that owns the fix:

- Skill changes go to the skills repository, even when the session ran
  against another project from the Home Repo.
- Project instructions, standards, and checks go to the target project.
- The glossary goes to `GLOSSARY.md` in the target project's root.
- Other durable knowledge goes to the Home Repo's `docs/<project>/`.

Installed copies of skills are never edited, because the next sync would
overwrite the change.

## Common questions

**Which session does it review?**

The current one by default. Name another session or run to review that
instead.

**Does it edit skills on its own?**

No. It presents findings in order of severity, waits for your approval, and
then edits only the approved ones. Larger skill changes are handed to
`skill-authoring`.

**Does it commit?**

No. It suggests one Conventional Commit message per changed repository.

**What if a mistake could be caught by a tool?**

It proposes a deterministic check (for example a PHPStan or PHP CS Fixer rule)
before proposing a written standard.

## It's working if

- Every finding cites evidence from the session, not a guess.
- Each finding names the repository that owns the fix.
- Skill changes land in the skills repository, never in an installed copy.
- Mechanical mistakes get checks, and judgement calls get written standards.
- Only approved findings are applied.

## Where it fits

This is workflow step 05, after shared understanding, specification, ticket
breakdown, and implementation. Its output feeds the next run of the same
workflow.
