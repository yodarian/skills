---
name: workflow-04-implement
description: Implement approved local tickets one at a time with test-first development, focused verification, and review before moving to the next ticket.
metadata:
  credits:
    skill: implement
    author: Matt Pocock
    organisation: Matt Pocock
    url: "https://github.com/mattpocock/skills/blob/main/skills/engineering/implement/SKILL.md"
disable-model-invocation: true
---

# Workflow 04: Implement

Implement the approved ticket set one ticket at a time. Keep each ticket's
implementation, verification, review, and commit suggestion separate so the
history and review remain as small as the ticket breakdown promised.

## Select exactly one ticket

Read the ticket directory and its source specification. Choose the first
ticket whose blockers are complete. If the requested ticket is ambiguous,
state the candidate titles and ask the developer to choose.

Before changing code, report:

```text
🎯 **Ticket**: <number and title>
🚧 **Blocked by**: <completed blockers>
📐 **Scope**: <what this ticket includes and excludes>
```

Do not begin a later ticket while the selected ticket is incomplete.

Completion criterion: one ticket is selected, its blockers are satisfied, and
its acceptance criteria and exclusions are understood.

## Prepare the implementation

Read the relevant project instructions, glossary, ADRs, and existing code.
Confirm the ticket's review question and expected diff shape. Do not expand
the ticket because a neighboring improvement is tempting; record it for a
later ticket instead.

Call the Skill tool with `"test-driven-development"` before changing
behavior. Use the repository's own PHP test framework, commands, naming
conventions, and test seam.

Completion criterion: the implementation seam, focused test command, and
ticket boundary are known before production behavior changes.

## Implement the ticket

Follow the TDD loop for behavior changes:

1. Write one failing PHPUnit test for one behavior.
2. Run the focused test and confirm it fails for the intended reason.
3. Write the smallest production change that makes it pass.
4. Run the focused test and confirm it passes.
5. Repeat with the next behavior, one test at a time. Refactoring belongs to
   the review stage, not this loop.

Keep the loop inside the selected ticket. Prefer existing seams and repository
patterns. Use PHP examples and types that match the project. Run static
analysis or type checking regularly when the repository provides it.

For a ticket that is purely documentation, configuration, or mechanical and
has no behavior to test, use the repository's appropriate focused validation
instead and state why TDD does not apply.

Completion criterion: every ticket acceptance criterion is implemented, the
focused tests or validation pass, and no unrelated behavior was changed.

## Review the ticket

Before marking the ticket complete, call the Skill tool with `"code-review"`.
Give it the ticket's starting commit or fixed point, the source spec, and the
ticket file. Review only the selected ticket's diff.

Address confirmed findings, rerun the affected checks, and request another
focused review when the code changed materially. Keep review fixes within the
ticket; if a finding belongs to another ticket, record it without expanding
scope.

Completion criterion: the ticket diff passes the review or every remaining
finding is explicitly accepted by the developer.

## Close the ticket

Confirm:

- all acceptance criteria are checked
- focused tests and relevant static analysis pass
- the ticket's review question has a clear answer
- the diff matches the expected shape
- no unrelated work is included

Suggest a Conventional Commit message using the repository's `AGENTS.md`
format. Do not commit automatically.

Report the completed ticket and the next unblocked ticket. Stop and wait for
the developer before starting that next ticket.

When no unblocked ticket remains, recommend `workflow-05-improve` to review
the process and improve the skills.
