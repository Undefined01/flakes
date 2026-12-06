{ inputs, ... }:

{
  vscode-marketplace = inputs.nix-vscode-extensions.overlays.default;
  nur = inputs.nur.overlays.default;

  myPackages =
    final: prev:
    inputs.nixpkgs.lib.packagesFromDirectoryRecursive {
      callPackage = inputs.nixpkgs.lib.callPackageWith final;
      directory = ../pkgs;
    };

  darwin =
    final: prev:
    prev.lib.optionalAttrs prev.stdenv.hostPlatform.isDarwin {
      sparkle = final.darwinPkgs.sparkle-bin;
    };
}
