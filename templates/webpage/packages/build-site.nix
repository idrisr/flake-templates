{ writeShellApplication, pandoc, coreutils, findutils }:

writeShellApplication {
  name = "build-site";
  runtimeInputs = [ pandoc coreutils findutils ];
  text = ''
    if [[ ! -d src ]]; then
      echo "Missing src/ directory; run from the webpage project root." >&2
      exit 1
    fi

    if [[ -L site || ( -e site && ! -d site ) ]]; then
      echo "Expected site/ to be a regular output directory, not a symlink or file." >&2
      exit 1
    fi
    output=$(mktemp -d ./.site-build.XXXXXX)
    trap 'rm -rf -- "$output"' EXIT
    find src -type f -print0 | while IFS= read -r -d "" source; do
      relative="''${source#src/}"
      target="$output/$relative"
      if [[ "$source" == *.md ]]; then
        target="''${target%.md}.html"
      fi
      mkdir -p "$(dirname "$target")"
      if [[ "$source" == *.md ]]; then
        root=""
        remaining="$relative"
        while [[ "$remaining" == */* ]]; do
          root="../$root"
          remaining="''${remaining#*/}"
        done
        variables=(--variable "root=$root")
        case "$relative" in
          index.md) variables+=(--variable home-page=true) ;;
          definitions.md) variables+=(--variable definitions-page=true) ;;
        esac
        pandoc --defaults pandoc/defaults.yaml "''${variables[@]}" "$source" --output "$target"
      else
        cp "$source" "$target"
      fi
    done
    # Only replace generated output after every page has built successfully.
    mkdir -p site
    find site -mindepth 1 -delete
    cp -R "$output/." site/
    echo "Built site/"
  '';
}
