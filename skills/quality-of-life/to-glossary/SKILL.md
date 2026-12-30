---
name: to-glossary
description: Turn terms from the recent conversation, or from text or files the developer names, into reviewed glossary entries in the project's GLOSSARY.md.
disable-model-invocation: true
---

# To Glossary

Capture domain language that surfaced during work, and record it in the
project's glossary before it is forgotten or drifts. The developer decides
which terms enter the glossary. Propose first, write only what is approved.

## Resolve the source

The default source is the current conversation. If the developer names
another source (a pasted text, a file, a spec, a ticket, an earlier session),
read that instead. If the developer names specific terms, those are the
candidates and nothing else is mined.

Completion criterion: the source is read, and you can name it in one line.

## Resolve the glossary

Call the Skill tool with `"domain-modeling"` and follow its rules for
locating the documentation root and for the entry format. The default
location is `<project-root>/GLOSSARY.md`. Use the project's
existing glossary, glossary map, or documented layout when it defines a more
specific location. If the project is ambiguous, ask which project the terms
belong to.

Read the whole existing glossary before proposing anything. Create the file
only when at least one entry is approved.

Completion criterion: the target glossary path is known, and its existing
terms are read.

## Extract candidates

Collect terms that carry **domain meaning**: nouns and phrases the team uses
to talk about the problem, not the code. A good candidate:

- was defined, corrected, or argued about in the source
- is used with a specific meaning that a newcomer would guess wrongly
- names a concept that several people or components rely on

Leave out implementation names (classes, tables, methods), generic words,
task notes, and unresolved speculation. A term still under debate gets a
question to the developer, not an entry.

Classify each candidate against the existing glossary:

| Class          | Meaning                                              | Action                                                 |
| -------------- | ---------------------------------------------------- | ------------------------------------------------------ |
| **New**        | Not in the glossary                                  | Add an entry                                           |
| **Refinement** | In the glossary, source sharpens or extends it       | Update the entry                                       |
| **Synonym**    | Another name for an existing term                    | Record under the canonical term, or as a term to avoid |
| **Conflict**   | The source uses a term differently than the glossary | Raise it; the developer chooses which meaning stands   |

Completion criterion: every candidate has a class, and every excluded
candidate has a reason you could state on request.

## Propose the entries

Present the proposals in one list, most important first. Draft each entry in
the format from `domain-modeling`: a precise definition, plus includes,
excludes, example, and related terms where they help. Keep entries short.

```text
**<number>. <Term>** (<new | refinement | synonym | conflict>)
Proposed entry: <the entry text>
Basis: <where in the source the meaning came from>
```

For a conflict, show both meanings and recommend one. Then ask which
proposals to apply, and stop and wait for the answer. Accept edits to wording
and meaning.

## Write the entries

For each approved entry:

1. Write or update it in the glossary, keeping the file's existing order and
   style.
2. Update **Related** and **Excludes** lines in neighbouring entries when the
   new term changes them.
3. Re-read the result and confirm each term is defined once.

Completion criterion: every approved entry is written, no term is defined
twice, and the glossary contains no content the developer did not approve.

## Close

Report which terms were added, updated, and skipped, with the glossary path.
When the source also contained a costly, surprising, trade-off decision,
mention that `domain-modeling` can record it as an ADR. Do not write the ADR
unprompted.

Suggest a Conventional Commit message using the repository's `AGENTS.md`
format. Do not commit automatically.
