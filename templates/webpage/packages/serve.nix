{ writeShellApplication, darkhttpd, coreutils }:

writeShellApplication {
  name = "serve";
  runtimeInputs = [ darkhttpd coreutils ];
  text = ''
    if [[ ! -d site ]]; then
      echo "Missing site/ directory; run nix run .#build first." >&2
      exit 1
    fi
    port=$(cat .port)
    if [[ ! "$port" =~ ^[0-9]{4,5}$ ]] || (( 10#$port < 1024 || 10#$port > 65535 )); then
      echo "Expected an unprivileged port (1024–65535) in .port." >&2
      exit 1
    fi
    echo "Serving $PWD/site at http://127.0.0.1:$port"
    exec darkhttpd "$PWD/site" --addr 127.0.0.1 --port "$port" --hide-dotfiles
  '';
}
