## What it does

`create-questionnaires` turns unanswered engineering questions into explicit
handoffs. It confirms the intended audience for each question, then creates a
developer/research document and a stakeholder/product-owner document as
needed.

The developer/research document combines questions that can be answered by the
developer, another technical specialist, or repository research.

Files go under `<home-repo>/docs/<projectname>/<slug>/questionnaire/`.

## When to reach for it

Use this user-invoked supporting skill after
`shared-understanding` reports open questions. It is also useful whenever a
decision needs asynchronous input from more than one audience.

## Prerequisites

The unresolved questions and their context should be available from the
preceding conversation. The target repository's temporary-work conventions
should be available if the documents need to be shared from a specific
location.

## One classification at a time

The skill proposes a category for each question and asks the developer to
confirm or correct it before moving on. Developer, technical, and research
questions share one document. Product and domain questions go to the
stakeholder document.

The document shape comes from the co-located `QUESTIONNAIRE-FORMAT.md`
template, which can be adapted independently.

The files are named:

```text
developer-questionaire-<slug>.md
stakeholder-questionaire-<slug>.md
```

## Common questions

**Does it create empty files?**

No. A document is created only when at least one question belongs to that
audience.

**Does every open question block planning?**

No. The skill reports whether planning can continue with an explicit
assumption. Non-blocking uncertainty must still have a focused extension seam,
such as a domain policy or rule object.

## It's working if

- Every open question has a developer-confirmed category.
- Developer and research questions share one handoff.
- Stakeholder questions are kept in a separate handoff.
- Each created document is self-contained and ordered by decision impact.
- Planning blockers and required extension seams are reported.
