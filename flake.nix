{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
  };

  outputs = {
    self,
    nixpkgs,
  }: let
    systems = ["x86_64-linux" "aarch64-linux" "aarch64-darwin"];
    pkgsFor = system: nixpkgs.legacyPackages.${system} or (import nixpkgs {inherit system;});
    perSystem = expr: nixpkgs.lib.genAttrs systems (system: (expr (pkgsFor system)));
  in {
    packages = perSystem (pkgs: {
      default = pkgs.callPackage ./package.nix {};
    });
  };
}
