{
  description = "A Pandoc static site generator and development server";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.11";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { nixpkgs, flake-utils, ... }:
    flake-utils.lib.eachSystem
      [ "x86_64-linux" "aarch64-darwin" ]
      (system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
          builder = pkgs.callPackage ./packages/build-site.nix { };
          server = pkgs.callPackage ./packages/serve.nix { };
        in
        {
          formatter = pkgs.nixfmt-rfc-style;

          packages = {
            default = server;
            build = builder;
          };

          apps.default = {
            type = "app";
            program = "${server}/bin/serve";
          };

          apps.build = {
            type = "app";
            program = "${builder}/bin/build-site";
          };

          devShells.default = pkgs.mkShell {
            packages = [ builder server pkgs.just ];
          };
        }
      );
}
