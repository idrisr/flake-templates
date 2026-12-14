#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
scratch=$(mktemp -d "${TMPDIR:-/tmp}/webpage-test.XXXXXX")
trap 'rm -rf -- "$scratch"' EXIT
cp -R src pandoc "$scratch/"
cp .port justfile "$scratch/"
cd "$scratch"

mkdir -p "src/notes/deep folder"
cat > "src/notes/deep folder/page.md" <<'EOF'
---
title: Nested test
d3: true
scripts:
  - charts.js
---

## A section

:::: {#outer .intuition title="A < B & C"}
An inline equation: $a^2 + b^2 = c^2$.

::: example
**Formatted** content.
:::
::::

::: exercise
1. Try a problem.
:::
EOF
printf 'asset\n' > src/sample.txt
build-site
page="site/notes/deep folder/page.html"
grep -Fq 'href="../../style.css"' "$page"
grep -Fq 'href="../../index.html"' "$page"
grep -Fq 'href="../../definitions.html"' "$page"
grep -Fq 'src="../../theme.js"' "$page"
grep -Fq 'src="../../charts.js"' "$page"
grep -Fq 'href="#a-section"' "$page"
grep -Fq 'id="outer" class="intuition content-box"' "$page"
grep -Fq 'Intuition — A &lt; B &amp; C' "$page"
grep -Fq '<p>Example</p>' "$page"
grep -Fq '<p>Exercise</p>' "$page"
grep -Fq '<strong>Formatted</strong>' "$page"
grep -Fq 'class="math inline"' "$page"
grep -Fq 'mathjax@4.0.0/tex-svg.js' "$page"
grep -Fq 'd3@7.9.0/dist/d3.min.js' "$page"
if grep -Eq 'cdn.jsdelivr.net/npm/(mathjax|d3)' site/definitions.html; then
  echo 'Definitions page should not load unused math/chart libraries.' >&2
  exit 1
fi
cmp src/style.css site/style.css
cmp src/sample.txt site/sample.txt

# Deleted/renamed sources must not leave stale pages or assets behind.
mv "src/notes/deep folder/page.md" src/renamed.md
rm src/sample.txt
build-site
test -f site/renamed.html
test ! -e "$page"
test ! -e site/sample.txt

# Failed conversion must preserve the previous successful output.
cp site/index.html previous.html
printf '\nfilters:\n  - missing-filter.lua\n' >> pandoc/defaults.yaml
if build-site > failure.log 2>&1; then
  echo 'Expected invalid build settings to fail.' >&2
  exit 1
fi
cmp previous.html site/index.html
test -f site/renamed.html
test -z "$(find . -maxdepth 1 -name '.site-build.*' -print)"

current=$(cat .port)
just random-port
port=$(cat .port)
[[ "$port" -ge 49152 && "$port" -le 65535 && "$port" != "$current" ]]
printf 'Smoke tests passed.\n'
