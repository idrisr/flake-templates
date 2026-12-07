# Webpage

Run `nix run` to serve the current working directory at
<http://127.0.0.1:62744>. Stop with Ctrl-C.

Alternatively, enter the development shell with `nix develop` (or direnv), then
run `serve` from whichever directory you want to serve.

The port was randomly chosen once and is fixed in `flake.nix`. The server is
local-only and hides dotfiles. Add an `index.html` to make a home page; otherwise
the server shows a directory listing.
