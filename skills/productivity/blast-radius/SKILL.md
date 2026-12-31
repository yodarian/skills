---
name: blast-radius
description: Assess what an agent-made change could break beyond its diff, classify its merge danger, and prove the key safety fact before it ships.
metadata:
  credits:
    - skill: pr
      author: Matt Pocock
      organisation: Matt Pocock
      url: "https://github.com/mattpocock/skills/blob/main/skills/engineering/pr/SKILL.md"
    - skill: blast-radius
      author: Poteto (Lauren)
      organisation: Cursor
      url: "https://github.com/cursor/plugins/blob/main/pstack/skills/blast-radius/SKILL.md"
disable-model-invocation: true
---

# Blast Radius

Assess the merge danger of a completed change before it ships. This skill is
not limited to pull requests. Use it for a ticket, a local diff, a generated
change, a refactor, a configuration edit, or any other agent-made change that
needs a safety check.

The goal is not to list every caller. The goal is to find what the change could
break beyond the obvious diff, identify the fact that makes it safe or unsafe,
and prove that fact with the cheapest credible evidence.

## Pin the change

Identify the fixed point and the change under review. Read:

- the diff, including changed and untracked files
- the ticket or specification that authorized the change
- relevant project instructions, glossary, and ADRs
- symbols added, changed, deleted, or made observable

Describe what changed, including behavior the diff does not make obvious.
Separate the intended scope from incidental edits.

Completion criterion: the fixed point, change scope, intended behavior, and
reviewed files are explicit.

## Classify merge danger

Classify the decision as one of these doors:

- **Two-way door**: easy to roll back or change without destructive recovery,
  data migration, consumer coordination, or an irreversible external effect.
- **One-way door**: difficult or costly to reverse, such as destructive data
  changes, public contract changes, wire-format changes, irreversible
  migrations, or actions that already affect external systems.

Then classify the blast radius:

- **Narrow**: one local module, private behavior, and isolated verification.
- **Contained**: a small set of modules or one adapter with known consumers.
- **Wide**: shared interfaces, persistence, configuration, or several runtime
  paths can be affected.
- **Systemic**: cross-application contracts, data formats, migrations,
  infrastructure, or many independent consumers are involved.

Use the higher category when uncertainty itself can spread the failure. Explain
which surface determines the category.

Completion criterion: the door type and blast-radius category have a concrete
reason tied to the change.

## Map the affected surfaces

Follow the change beyond direct callers. Check the surfaces that apply:

- public interfaces and subclasses
- dependency injection and composition roots
- persistence schemas, migrations, and stored data
- serialized values, API responses, queues, and file formats
- configuration, feature flags, environment variables, and defaults
- lifecycle behavior, retries, concurrency, and cleanup
- external services and adapters
- background jobs, scheduled work, and CLI entry points
- observability, alerts, permissions, and operational runbooks
- tests that encode the old contract

Search is a starting point, not proof. Read the relevant implementation and
follow data or control flow where names stop revealing the impact. Check pinned
library versions and local adapters when a dependency's behavior matters.

Completion criterion: every applicable surface is marked affected, checked and
cleared, or not applicable with a reason.

## Find and prove the safety fact

Most changes have one or two facts that determine whether the main risk is
real. Examples:

- the new branch only receives already-validated values
- the migration is additive and the old reader remains compatible
- the adapter is the only code that can emit the changed wire format
- the cleanup call is idempotent and only removes expired records
- the feature flag defaults to the existing behavior

State the safety fact and grade its evidence:

1. **Claimed**: only an explanation or assumption.
2. **Located**: supported by a real `file:line`, library source, or config.
3. **Traced**: the bad path was followed and cannot reach the affected code.
4. **Executed**: a focused test or script runs the real code and would fail if
   the fact were false.
5. **Observed**: the behavior was reproduced in the running application or
   environment.

Aim for level 4 when the risk is meaningful. Use a small focused test or
script, the real adapter, and the project's own commands. Mark the fact
unproven when execution is blocked. Do not turn an unsupported assumption into
a confident conclusion.

Completion criterion: the key safety fact is proven at the highest practical
level and the remaining uncertainty is named.

## Report real risks

Report only risks supported by the change and evidence. For each confirmed or
plausible risk, include:

- failure mode
- affected file, symbol, contract, or surface
- likelihood: low, medium, or high
- impact: low, medium, or high
- evidence and the cheapest check that would catch it

Keep cleared concerns separate from open risks. A search that finds no caller
is useful evidence, but say exactly what was searched and what it does not
prove.

Completion criterion: risks are prioritized by likelihood and impact, cited to
real evidence, and separated from concerns that were checked and cleared.

## Return the decision

Use this format:

```text
## Change

<what changed and what is not included>

## Merge danger

**Door:** <one-way or two-way>
**Blast radius:** <narrow, contained, wide, or systemic>
<why this classification applies>

## Safety fact

<the fact the change is safe because of>
**Evidence level:** <claimed, located, traced, executed, or observed>
<proof or why it remains unproven>

## Risks

- [<likelihood>/<impact>] <failure mode and citation>

## Cleared

- <checked surface and why it is not affected>

## Before shipping

<the cheapest remaining test, script, rollout guard, or follow-up>
```

If a one-way door remains unproven, stop at the decision and ask for the
evidence or approval needed before shipping. Do not make the change safer by
silently widening its scope.
