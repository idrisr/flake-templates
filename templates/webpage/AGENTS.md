# Webpage template

- Run commands from the project root. `nix run .#build` builds; `nix run` serves
  that working directory's `site/`, not the Nix store or the repository root.
- Author pages in `src/`, starting with YAML `title` metadata. Use `##` for
  sections; these populate the page's table of contents.
- Keep definitions in `src/definitions.md` and link to their heading fragments.
- Use fenced Divs (`::: intuition`, `::: example`, or `::: exercise`) for
  tcolorbox-style blocks. Optional `title` attributes add subtitles. The
  `pandoc/boxes.lua` filter generates title bars and body wrappers.
- Use `.html` page links, relative to the source page. Non-Markdown assets are
  copied unchanged. Nested directories are supported.
- Shared HTML lives in `pandoc/page.html`, build settings in
  `pandoc/defaults.yaml`, and styling in `src/style.css`.
- Keep the top navigation pinned during scrolling, including on mobile.
- Keep application derivations in `packages/`, wired with `pkgs.callPackage`.
- `.port` is read at server startup. `just random-port` changes it explicitly.
- Math uses `$...$` or `$$...$$` and MathJax. Set `d3: true` and a `scripts`
  list in page metadata for D3 figures; script paths are site-root-relative.
- CDN versions are pinned in the HTML template and Pandoc defaults. Preserve
  text fallbacks for figures and document any new network requirements.
- Theme colors are CSS variables; preserve system preference, manual override,
  and readable boxes and figures in both light and dark modes.
- Do not edit generated `site/` files. Successful builds replace all contents;
  failed conversions leave the previous output intact.
- Validate both application builds and check generated navigation, heading
  anchors, and asset paths for a nested page after layout changes.
