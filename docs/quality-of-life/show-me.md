## What it does

`show-me` helps you understand the current topic visually. It picks the
smallest view that makes the key point clear: pseudocode, a call tree, a
component tree, a file tree, a diff sketch, a Mermaid diagram, or a focused
HTML artifact.

The terminal cannot render Mermaid. So Mermaid diagrams are written to an HTML
page and opened in your browser instead of being pasted into the answer.
Every other visual stays inline as text.

## When to reach for it

Invoke it explicitly when you want a visual explanation, diagram, comparison,
or layout of the current topic. It is not limited to pull requests.

## Mermaid pages

All Mermaid diagrams of an answer go on one page at
`<home-repo>/.scratch/visuals/<slug>/diagrams.html`, each under a short
heading. Later diagrams on the same topic are added to the same page. The page
loads Mermaid from a CDN, so it needs a network connection.

## Common questions

**Where are HTML artifacts saved?**

Under `<home-repo>/.scratch/visuals/<slug>/`.

**Does it open the page for me?**

Yes, with `xdg-open` on Linux or `open` on macOS.

**Does it create a full architecture diagram?**

Only when requested. It keeps the visual limited to what the current question
needs.

## It's working if

- The visual appears next to a short explanation, not after a long one.
- The representation matches the question being asked.
- Mermaid diagrams are on the HTML page and not pasted as source in the answer.
- The visual contains only relevant nodes, transitions, or changes.

## Where it fits

This is a user-invoked quality-of-life skill for visual communication. It can
support `codebase-design`, implementation discussions, reviews, and planning,
but it is not tied to any one workflow.
