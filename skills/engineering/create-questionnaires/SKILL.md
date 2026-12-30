---
name: create-questionnaires
description: Classify unanswered engineering questions with the developer and create separate developer/research and stakeholder questionnaires.
metadata:
  credits:
    skill: to-questionnaire
    author: Matt Pocock
    organisation: Matt Pocock
    url: "https://github.com/mattpocock/skills/blob/main/skills/productivity/to-questionnaire/SKILL.md"
disable-model-invocation: true
---

# Create Questionnaires

Turn unresolved questions into asynchronous handoffs for the people who hold
the missing context. The developer remains the decision-maker about where
each question belongs.

## Gather the open questions

Read the unresolved questions from the preceding shared-understanding work.
Preserve their wording and the decision each answer affects. If the questions
are not available, ask the developer to provide them before continuing.

Separate the questions into exactly two possible destinations:

- **Developer / research**: questions the developer can answer, another
  developer or technical specialist can answer, or repository research can
  resolve.
- **Stakeholder / product owner**: questions requiring product intent, domain
  knowledge, business rules, priorities, or user-facing expectations.

Research questions always belong in the developer / research document.

## Confirm each destination

Handle one question at a time. For every question, show the proposed
destination and the reason:

```text
❓ **Open question**: <one unresolved question>

💡 **Suggested category**: <Developer / research | Stakeholder / product owner>

Reason: <why this audience is the best first source>

Does this category fit?
```

Wait for the developer to confirm or correct the category before presenting
the next question. If the developer corrects it, use the corrected category
without arguing. A question belongs in one document only.

Completion criterion: every open question has an explicitly confirmed
destination.

## Resolve the output directory

Identify the target project in the Home Repo and use:

```text
<home-repo>/docs/<projectname>/<slug>/questionnaire/
```

Preserve an existing documented questionnaire location when one exists.
Create the directory only when at least one questionnaire is needed.

## Write the documents

Use [QUESTIONNAIRE-FORMAT.md](./QUESTIONNAIRE-FORMAT.md) as the document
template. It is co-located with this skill so it can be adapted independently.

Create only the documents that have at least one question:

```text
developer-questionaire-<slug>.md
stakeholder-questionaire-<slug>.md
```

Use the requested spelling `questionaire` in the filenames.

Order questions by the importance of the decision they unblock. Keep each
question to one idea. Include enough context for someone outside the current
conversation to answer without reconstructing the entire task.

Completion criterion: each confirmed question appears in exactly one document,
and each created document is self-contained.

## Report planning impact

For each unanswered question, state whether planning is:

- **⛔ blocked**, because the answer affects scope, success criteria, business
  rules, or an architectural constraint
- **🟡 able to continue**, because the current assumption is safe and
  reversible

For every non-blocking question, name the extension seam planning must preserve.
If the answer may change whether an action is allowed, prefer a focused domain
policy or rule object over spreading the assumption through application
callers.

Report both document paths and the planning recommendation when complete.
