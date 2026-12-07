{
  description = "A simple static webpage development server";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.05";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { nixpkgs, flake-utils, ... }:
    flake-utils.lib.eachSystem
      [ "x86_64-linux" "aarch64-darwin" ]
      (system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
          # Randomly chosen once; keep the URL stable between runs.
          port = 62744;
          server = pkgs.writeShellApplication {
            name = "serve";
            runtimeInputs = [ pkgs.darkhttpd ];
            text = ''
              echo "Serving $PWD at http://127.0.0.1:${toString port}"
              exec darkhttpd "$PWD" --addr 127.0.0.1 --port ${toString port} --hide-dotfiles
            '';
          };
        in
        {
          formatter = pkgs.nixfmt-rfc-style;

          packages.default = server;

          apps.default = {
            type = "app";
            program = "${server}/bin/serve";
          };

          devShells.default = pkgs.mkShell {
            packages = [ server ];
          };
        }
      );
}
