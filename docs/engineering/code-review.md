## What it does

`code-review` reviews the changes since a fixed point (a commit, branch, tag,
or merge-base) along two axes: Standards, meaning the repository's documented
coding standards, and Spec, meaning what the originating issue or spec asked
for. Each axis runs in its own fresh-context sub-agent, and the two reports
are shown side by side.

## When to reach for it

The agent may invoke it before closing a ticket. Use it when reviewing a
branch, a PR, or work-in-progress, or when you ask to "review since X".

## How the review runs

The skill pins the fixed point and checks that the diff is not empty. It then
finds the spec from commit-message issue references, a path you pass, or a
spec file in the Home Repo or the project, and asks you when none is found.
The Standards sub-agent receives the repository's documented standards plus a
fixed smell baseline. The Spec sub-agent receives the spec and reports missing,
unrequested, and wrongly implemented behavior.

## Common questions

**Does the review fix the code?**

No. It reports findings. `workflow-04-implement` owns fixes and reruns the
affected checks.

**Is there an overall verdict?**

No. The axes are never merged or reranked, because a change can pass one and
fail the other. The closing line gives the finding count and the worst issue
per axis.

**What if there is no spec?**

The Spec sub-agent is skipped and the report says "no spec available".

## It's working if

- The fixed point resolves and the diff is non-empty before any sub-agent starts.
- Standards and Spec are reported separately and not reranked.
- Smell findings are labelled judgement calls, and a documented repository
  standard overrides the baseline.
- Spec findings quote the spec line they rest on.

## Where it fits

This is a reusable model-invoked review discipline used by
`workflow-04-implement` before a ticket is closed.
