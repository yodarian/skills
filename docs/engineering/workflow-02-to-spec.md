## What it does

`workflow-02-to-spec` turns a confirmed shared understanding into a durable,
implementation-ready specification. It synthesizes the existing conversation
and repository context instead of reopening the interview.

It records the problem, proposed solution, user stories, implementation and
testing decisions, non-goals, and any open assumptions with their extension
seams.

## When to reach for it

Invoke it after `shared-understanding` has produced an explicit confirmation.
If blocking questions are still unanswered, use `create-questionnaires` first.

The default output is `<home-repo>/.scratch/<projectname>/<slug>/spec.md`.

## Prerequisites

The confirmed shared understanding, relevant project instructions, glossary,
ADRs, and any questionnaire answers should be available.

## Test seam before prose

The skill identifies the highest existing seam for verification and records it
in the specification. Non-blocking uncertainty remains visible and is isolated
behind a focused policy, rule, or interface. A separately approved draft is
not required when the intent is already confirmed.

## Common questions

**Does this restart the interview?**

No. It consumes the confirmed understanding and stops if a blocking question
is still unresolved.

**Does it implement the feature?**

No. It writes the specification and names the next implementation step.

**Does every open question block the spec?**

No. A safe, reversible assumption can remain in the spec if its possible
change is isolated behind an explicit extension seam.

## It's working if

- Blocking questions prevent premature specification.
- The primary test seam is confirmed before the spec is written.
- Every success criterion and constraint from the shared understanding appears.
- Non-blocking assumptions and their replacement points are explicit.
- The generated spec is written to the correct project documentation path.

## Where it fits

This is workflow step 02, after shared understanding and any required
questionnaire handoffs. It produces the artifact that a planning or
implementation skill can use next.
