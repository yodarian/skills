# HTML Report Format

The review is one self-contained HTML file at
`<home-repo>/.scratch/visuals/architecture-review-<project>-<date>/report.html`.
Tailwind and Mermaid come from CDNs. Mermaid handles graph-shaped diagrams
reliably. Hand-built divs and inline SVG handle editorial visuals (mass
diagrams, cross-sections). Mix them: Mermaid for everything looks generic.

## Scaffold

```html
<!doctype html>
<html lang="en">
  <head>
    <meta charset="utf-8" />
    <title>Architecture review for {{project name}}</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <script type="module">
      import mermaid from "https://cdn.jsdelivr.net/npm/mermaid@11/dist/mermaid.esm.min.mjs";
      mermaid.initialize({ startOnLoad: true, theme: "neutral" });
    </script>
    <style>
      .seam {
        stroke-dasharray: 4 4;
      }
      .leak {
        stroke: #dc2626;
      }
      .deep {
        background: linear-gradient(135deg, #0f172a, #1e293b);
      }
    </style>
  </head>
  <body class="bg-stone-50 text-slate-900 font-sans">
    <main class="max-w-5xl mx-auto px-6 py-12 space-y-12">
      <header>...</header>
      <section id="candidates" class="space-y-10">...</section>
      <section id="top-recommendation">...</section>
    </main>
  </body>
</html>
```

The only scripts are the Tailwind CDN and the Mermaid import. The report is
otherwise static.

## Header

Project name, date, and a compact legend: solid box = module, dashed line =
seam, red arrow = leakage, thick dark box = deep module. Go straight into the
candidates, with no introduction.

## Candidate card

The diagrams carry the weight. Prose is sparse and plain. Each candidate is
one `<article>` with:

- **Title**: names the deepening, for example "Collapse the Order intake
  pipeline".
- **Badge row**: recommendation strength (`Strong` emerald, `Worth exploring`
  amber, `Speculative` slate) and the dependency category from
  [DEEPENING.md](../codebase-design/DEEPENING.md).
- **Files**: monospaced list (`font-mono text-sm`), PHP namespaces or paths.
- **Before / After diagram**: the centrepiece, two columns side by side.
- **Problem**: one sentence.
- **Solution**: one sentence.
- **Wins**: bullets of six words or fewer, in glossary terms.
- **ADR callout** (if any): one line in an amber-tinted box.

If a diagram needs a paragraph to be understood, redraw the diagram.

## Diagram patterns

Pick the pattern that fits each candidate and vary them.

### Mermaid graph (dependencies and call flow)

Use a `flowchart` when the point is "X calls Y calls Z, and look at the mess".
Wrap it in a Tailwind card. Colour leakage edges red and the deep module
dark with `classDef`. Sequence diagrams suit "before: 6 round-trips, after:
1".

```html
<div class="rounded-lg border border-slate-200 bg-white p-4">
  <pre class="mermaid">
    flowchart LR
      A[OrderController] --> B[OrderValidator]
      B --> C[OrderRepository]
      C -.leak.-> D[PricingClient]
      classDef leak stroke:#dc2626,stroke-width:2px;
      class C,D leak
  </pre>
</div>
```

### Hand-built boxes and arrows

Modules as bordered `<div>`s, arrows as inline SVG `<line>` or `<path>`
elements over a relative container. Use it when the "after" should read as
one thick-bordered deep module with greyed-out internals.

### Cross-section (layered shallowness)

Stack horizontal bands (`h-12 border-l-4`) for the layers a call passes
through. Before: six thin layers doing nothing. After: one thick band for the
consolidated responsibility.

### Mass diagram (interface as wide as implementation)

Two rectangles per module: interface surface and implementation. Before: the
interface is nearly as tall as the implementation (shallow). After: a short
interface over a tall implementation (deep).

### Call-graph collapse

Before: a tree of calls as nested boxes. After: the same tree collapsed into
one box, with the now-internal calls faded inside it.

## Style

- Editorial, not dashboard. Generous whitespace, `font-serif` headings on
  stone and slate.
- One accent (emerald or indigo), red for leakage, amber for warnings.
- Diagrams about 320px tall, so before and after sit side by side without
  scrolling.
- Module labels in `text-xs uppercase tracking-wider`, so they read as
  schematic.

## Top recommendation

One larger card: candidate name, one sentence on why, an anchor link to its
card.

## Tone

Plain and concise, with architectural nouns and verbs straight from the
`codebase-design` glossary.

**Use exactly:** module, interface, implementation, depth, deep, shallow,
seam, adapter, leverage, locality.

**Never substitute:** component, service, unit (for module); API, signature
(for interface); boundary (for seam); layer, wrapper (for module).

Phrasings that fit:

- "Order intake module is shallow: interface nearly matches the
  implementation."
- "Pricing leaks across the seam."
- "Deepen: one interface, one place to test."
- "Two adapters justify the seam: HTTP in production, in-memory in tests."

Wins name the gain in glossary terms: "locality: bugs concentrate in one
module", "leverage: one interface, N call sites". Skip "easier to maintain"
and "cleaner code". Cut hedging and throat-clearing. If a sentence could be a
bullet, make it one.
