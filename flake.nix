{
  description = "cargo-rbmt: Maintainer tools for rust-bitcoin projects";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
      in
      {
        packages = {
          cargo-rbmt = pkgs.rustPlatform.buildRustPackage {
            pname = "cargo-rbmt";
            version = "0.3.0";
            src = ./.;
            cargoLock.lockFile = ./Cargo.lock;
            cargoBuildFlags = [ "--package" "cargo-rbmt" ];
            cargoTestFlags = [ "--package" "cargo-rbmt" ];
          };
          default = self.packages.${system}.cargo-rbmt;
        };
      }
    );
}
