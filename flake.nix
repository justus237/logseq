{
  description = "Logseq OG desktop development shell";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-26.05-darwin";

  outputs = { nixpkgs, ... }:
    let
      pkgs = nixpkgs.legacyPackages.aarch64-darwin;
    in
    {
      # No Nix C compiler: native Node modules build with Xcode's clang.
      devShells.aarch64-darwin.default = pkgs.mkShellNoCC {
        packages = [
          pkgs.nodejs_22
          pkgs.jdk17
          pkgs.python311
          (pkgs.yarn.override { nodejs = pkgs.nodejs_22; })
          (pkgs.clojure.override { jdk = pkgs.jdk17; })
        ];
      };
    };
}
