---
title: My site
subtitle: Notes, ideas, and definitions
lang: en
d3: true
scripts:
  - charts.js
---

## Welcome

This is the main page of your notes. Start writing here, and keep shared
terminology on the [definitions page](definitions.html).

## Getting started

Edit `src/index.md`, then build and preview from the project directory:

```sh
nix run .#build
nix run
```

The navigation bar stays at the top while you scroll. The sidebar links to
sections on the current page; on smaller screens it appears above the content.

## Writing pages

Add Markdown files under `src/`. Each page starts with a title:

```markdown
---
title: A new page
---

## First section

Your notes go here.
```

Use second-level headings for sections, and `.html` destinations for page links.
For example, link to a [specific definition](definitions.html#static-site).

### Assets and nested pages

Images and other assets in `src/` are copied alongside the generated pages.
Subdirectories are preserved, and the shared navigation and stylesheet work
from nested pages too.

## Content boxes

Mark a block as `intuition`, `example`, or `exercise`. Pandoc adds its title
bar and framed body automatically; the optional `title` adds a subtitle.

::: {.intuition title="A shared vocabulary"}
Explain a term once on the definitions page, then link to it wherever it is
used. Readers can follow the link without losing the flow of your notes.
:::

::: example
A link to `[static site](definitions.html#static-site)` takes the reader
straight to that definition.
:::

::: {.exercise title="Add your first definition"}
1. Add a definition to the definitions page.
2. Link to it from this page.
3. Rebuild and check the link in your browser.
:::

Write a box like this:

```markdown
::: {.intuition title="Why this works"}
Your explanation, with **formatting**, links, or lists.
:::
```

For a default title, use just `::: intuition`, `::: example`, or `::: exercise`.

## Mathematics

Write inline math between dollar signs, such as $a^2 + b^2 = c^2$.
Use double dollar signs for a display equation:

$$
\sum_{k=1}^{n} k = \frac{n(n+1)}{2}.
$$

MathJax renders the formulas in your browser. Math also works inside boxes:

::: {.intuition title="Pairing terms"}
The first and last terms add to $n+1$, as do the second and second-to-last.
Pairing them explains the factor $\frac{n(n+1)}{2}$.
:::

## Interactive figures

The example below is drawn with D3. Hover over a bar to see its value.
Its data and drawing code live in `src/charts.js`.

:::: {#sample-chart .chart}
::: {.chart-fallback}
Example values: A = 4, B = 7, C = 5, D = 9. The chart requires JavaScript
and access to the D3 CDN; these values remain available without it.
:::
::::

To enable D3 on another page, add `d3: true` and a `scripts` list to its YAML
metadata. Script paths are relative to the site root, including on nested pages.

## Appearance

The site follows your system's light/dark preference automatically.
Use the navigation bar's theme button to cycle through auto, light, and dark.
Your selection is remembered in this browser when storage is available.
