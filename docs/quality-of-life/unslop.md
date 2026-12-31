## What it does

`unslop` cuts AI tells from writing. It scans the text against a list of
numbered rules, rewrites each hit, and preserves the meaning and the intended
tone. The rules cover stock words, padded sentences, vague claims, chatbot
phrases, and decorative formatting.

Rule numbers are stable ids that other skills can cite. A removed rule leaves
a gap rather than renumbering.

## When to reach for it

Invoke it on any text that reads as generated: a README, a pull request
description, a commit message, docs, an email, or a changelog entry.

## What it checks

Examples of the rules: "delve" and "crucial" are cut (rule 7), "serves as"
becomes "is" (rule 8), "not just X, but Y" becomes the point itself (rule 9),
em dashes become periods or commas (rule 13), and a sentence that could appear
unchanged in another project's docs is cut or made specific (rule 27).

## German text

German text is checked with the same numbered rules. A German reference gives
the German forms of each rule with rewrites, for example "Darüber hinaus",
"nahtlos", "dient als", nominal style, and "Zusammenfassend lässt sich sagen".
The text is never translated, and its form of address (du or Sie) stays.

## Common questions

**Will it change what my text says?**

It is told to preserve meaning and match the intended tone.

**Will every text sound the same afterwards?**

It removes patterns rather than applying one house voice.

**Does it work on documents that agents read?**

It scans any writing. For skills and `AGENTS.md`, `writing-for-agents` is the
better fit.

## It's working if

- Stock words, filler, and chatbot phrases are gone.
- Facts, numbers, names, and links are unchanged.
- The tone still matches the author.

## Where it fits

It is a support skill for any step that produces writing people read, for
example before opening a pull request.
