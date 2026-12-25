{ pkgs, lib, typixLib, fontPaths, typstPackages, src }:
let
  mkCollections = { fromYear ? 1987, throughYear ? 2026 }:
    assert lib.assertMsg (builtins.isInt fromYear && builtins.isInt throughYear
      && 1987 <= fromYear && fromYear <= throughYear && throughYear <= 2026)
      "collection years must satisfy 1987 <= fromYear <= throughYear <= 2026";
    typixLib.mkTypstDerivation {
      name = "math-topic-collections";
      inherit src fontPaths;
      emojiFont = null;
      unstable_typstPackages = typstPackages;
      nativeBuildInputs = [ pkgs.python3 ];
      buildPhaseTypstCommand = ''
        python3 scripts/build-collections.py --output "$out" \
          --from-year ${toString fromYear} --through-year ${toString throughYear}
      '';
      installPhaseCommand = "true";
    };
in {
  inherit mkCollections;
  collections = mkCollections {};
}
