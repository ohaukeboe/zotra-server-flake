{
  description = "Zotra server - A wrapper around Zotero translation server with attachment support";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs =
    {
      self,
      nixpkgs,
      flake-utils,
    }:
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
      in
      {
        packages = {
          zotra-server = pkgs.buildNpmPackage {
            pname = "zotra-server";
            version = "1.0.0";

            src = pkgs.fetchFromGitHub {
              owner = "mpedramfar";
              repo = "zotra-server";
              rev = "1973b491f0c845bc2439c3f9ba43766ae1e67ccc";
              sha256 = "sha256-h9/kZEGQyECpRUPzX1jbt1pbAX6nyRBFbbXtY8eeZKc=";
              fetchSubmodules = true;
            };

            npmDepsHash = "sha256-esw07dNaf5EDBUs0RSBxmPVqtUjsTON7AfB/LgcyVvo=";

            makeCacheWritable = true;

            dontNpmBuild = true;

            meta = with pkgs.lib; {
              description = "A wrapper around Zotero translation server that adds support for fetching attachments";
              homepage = "https://github.com/mpedramfar/zotra-server";
              license = licenses.agpl3Only;
              platforms = platforms.all;
            };
          };

          default = self.packages.${system}.zotra-server;
        };

        apps = {
          zotra-server = {
            type = "app";
            program = "${self.packages.${system}.zotra-server}/bin/zotra";
          };

          default = self.apps.${system}.zotra-server;
        };

        devShells.default = pkgs.mkShell {
          buildInputs = with pkgs; [
            nodejs
            git
          ];
        };
      }
    );
}
