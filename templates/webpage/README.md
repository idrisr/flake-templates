# Webpage

Write Markdown in `src/`, starting with `src/index.md`. From this directory, run:

```sh
nix run .#build
nix run
```

The build app uses Pandoc to convert every `src/**/*.md` file into a standalone
HTML page in `site/`, preserving subdirectories (`src/index.md` becomes
`site/index.html`). Other files, such as images and CSS, are copied unchanged.
Use `.html` destinations for links between pages in your Markdown.

## Page layout

- `src/index.md`: main page.
- `src/definitions.md`: shared definitions, linked by heading fragments.
- `src/style.css`: responsive layout with an approximately 80-character text
  width and a top navigation bar that stays pinned during scrolling.
- `pandoc/page.html`: shared HTML, navigation, and sidebar table of contents.
- `pandoc/defaults.yaml`: Pandoc input/output and table-of-contents settings.

Give each page YAML `title` metadata and use `##` headings for sections.
Nested pages get correct relative links to the shared navigation and stylesheet.
The sidebar stays visible on desktop and sits above the content on mobile.
Change the site name and shared navigation in `pandoc/page.html`.

### Content boxes

Use `intuition`, `example`, or `exercise` to make a tcolorbox-style block:

```markdown
::: {.intuition title="Why this works"}
Your explanation goes here, with **Markdown** formatting.
:::
```

Pandoc's `pandoc/boxes.lua` filter generates a colored title bar and framed,
tinted body. Titles default to “Intuition,” “Example,” or “Exercise”; the
optional `title` appends a subtitle. For the default, use `::: example`.
Add an anchor with `{#my-example .example title="A worked example"}`.
Lists, code, and other Markdown work inside boxes. For nested boxes, use
four colons on the outer fences and three on the inner fences.
Live examples are on the main page; colors and borders live in `src/style.css`.

### Mathematics

Use `$a^2 + b^2 = c^2$` for inline math and `$$ ... $$` on separate lines
for display equations. Math works inside content boxes too. Pandoc prepares
the TeX and loads MathJax only on pages containing math.

### D3 figures

Enable D3 and your own drawing scripts in a page's YAML metadata:

```yaml
title: My figure
d3: true
scripts:
  - charts.js
```

Add a container such as `::: {#sample-chart .chart}` with a closing `:::`.
`src/charts.js` contains the example bar chart; replace its data or add your
own scripts. Script paths are relative to the site root, even on nested pages.
Provide text descriptions or data alongside figures for accessibility and
when JavaScript is unavailable.

MathJax 4.0.0 and D3 7.9.0 load from jsDelivr and need internet access.
Ordinary content, styling, and theme switching work offline. To self-host,
copy the libraries and their required resources under `src/` and update
the URLs in `pandoc/page.html` and `pandoc/defaults.yaml`.

### Light and dark mode

The default follows the system preference, even without JavaScript.
The navigation button cycles through auto, light, and dark, saving the
choice in browser storage when available. `src/theme.js` applies the saved
choice before styles load; theme colors are defined in `src/style.css`.

## Local preview

Run from the project root: `nix run` serves only `$PWD/site/` on localhost,
using the port saved in `$PWD/.port`. The server prints its URL. Stop with Ctrl-C.
Re-run the build app after editing sources. It builds into a temporary
directory first, then replaces the contents of `site/`, removing stale pages
and assets. A conversion failure leaves the previous site intact. Keep only
generated files in `site/`; do not put handwritten files there.

Alternatively, enter the development shell with `nix develop` (or direnv), then
run `build-site` and `serve` from the project root.

To choose a new random unprivileged port once, run inside the development shell:

```sh
just random-port
```

This saves a different port in the range 49152–65535 to `.port`. It stays
fixed across server starts until you run the recipe again. Restart the server
after changing it. The recipe does not check whether the port is already in use.

The server is local-only and hides dotfiles. Generated files in `site/` are
ignored by Git.

## Checks

Run `nix develop --command just test` for build smoke tests. They use an isolated
temporary project to check nested links, content boxes, math, conditional script
loading, stale-output cleanup, failed-build preservation, and port selection.

Optional browser checks in `tests/browser.cjs` require Node.js, Playwright with
Chromium installed, a running preview, and internet access for the CDN scripts:

```sh
SITE_URL="http://127.0.0.1:$(cat .port)" node tests/browser.cjs
```

If Playwright is installed outside this project, set `PLAYWRIGHT_MODULE` to its
absolute module path. The checks cover rendered math/charts, theme persistence,
mobile navigation, and fallbacks without CDN access, storage, or JavaScript.
