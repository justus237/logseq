{
  description = "Logseq OG desktop app";

  # logseq-og is not in the 26.05 release branch.
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

  outputs = { self, nixpkgs }:
    let
      pkgs = nixpkgs.legacyPackages.aarch64-darwin;
    in
    {
      packages.aarch64-darwin.default = pkgs.logseq-og.overrideAttrs { src = self; };

      # Same toolchain as the logseq-og package. Its nativeBuildInputs can't be
      # reused directly because they include a stub `git`.
      devShells.aarch64-darwin.default = pkgs.mkShell {
        packages = [
          pkgs.clojure
          pkgs.nodejs-slim
          pkgs.nodejs-slim.npm
          (pkgs.nodejs-slim.python.withPackages (ps: [ ps.setuptools ]))
          pkgs.yarn
          pkgs.cctools
          pkgs.xcbuild
          pkgs.clang_20 # newer clang breaks node-addon-api on darwin
        ];
      };
    };
}
