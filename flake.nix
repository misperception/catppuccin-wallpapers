{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
  };

  outputs = { self, nixpkgs }: let
    system = "x86_64-linux";
    pkgs = import nixpkgs { inherit system; };
  in {
    packages.${system}.make-preview = pkgs.writeShellScriptBin "make-preview" ''
      export PATH=$PATH:${pkgs.lib.makeBinPath [ pkgs.catppuccin-catwalk ]}
      ${./make-preview.sh}
    '';
  };
}
