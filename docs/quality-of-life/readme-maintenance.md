## What it does

This skill keeps a repository's `README.md` useful as an onboarding and local
setup entry point. It audits the repository, separates essential setup from
long-form documentation, updates the README, and verifies that commands and
links still point to real things.

The defining constraint is locality: setup instructions must be derived from
the repository's maintained files and tooling rather than copied from memory
or an unrelated project.

## When to reach for it

You invoke this skill by typing its name, and the agent will not start it on
its own.

Reach for it when a README is stale, too long, missing setup guidance, or
references paths and commands that may no longer exist.

## Prerequisites

The target repository and its current README should be available. The skill
also needs access to the repository's scripts, configuration, documentation,
and documented test or development commands.

## Keep the README shallow

The README should explain the project and get a developer started. Architecture
details, process guides, testing policy, and maintenance notes belong in
focused documents under `docs/`, with links from the README when appropriate.

## Common questions

**Does this skill write a general project guide?**

No. It keeps the README focused on orientation and setup, then moves expanded
material into the repository's documentation structure.

**What if a README command is not defined anywhere?**

The command is an unresolved setup dependency. The skill should locate the
maintained source or ask where the command belongs before documenting it.

**Does it validate links as well as prose?**

Yes. Local paths, documentation links, and referenced commands should be
checked against the repository before the README is considered complete.

## It's working if

- A new developer can understand the project and start locally from the
  README.
- Every documented local path resolves.
- Every documented command has a maintained source.
- Long-form material is placed in `docs/` instead of expanding the README.
- The README's claims match the current repository.

## Where it fits

This is a standalone maintenance skill. Use it when the README itself needs
attention, independently of the feature workflow. Run it before relying on a
README as the setup source for another workflow.
