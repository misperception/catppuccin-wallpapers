{
  stdenvNoCC,
  lib,
  inkscape,
  catppuccin-whiskers,
  flavors ? ["latte" "frappe" "macchiato" "mocha"],
}:
stdenvNoCC.mkDerivation {
  name = "catppuccin-wallpapers";
  nativeBuildInputs = [inkscape catppuccin-whiskers];
  src = lib.fileset.toSource {
    root = ./.;
    fileset = lib.fileset.unions [./Makefile ./templates];
  };
  buildPhase = ''
    runHook preBuild
    make clean
    make ${lib.concatStringsSep " " flavors}
    runHook postBuild
  '';
  installPhase = ''
    runHook preInstall
    mkdir -p $out
    cp -t "$out" */*/*.png
    runHook postInstall
  '';
}
