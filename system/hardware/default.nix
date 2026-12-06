{ lib, ... }:

{
  imports = [
    ./audio.nix
    ./bluetooth.nix
    ./graphics.nix
  ];

  options.custom.system.stacks.hardware = {
    audio.enable = lib.mkEnableOption "Enable audio configuration.";
    bluetooth.enable = lib.mkEnableOption "Enable Bluetooth configuration.";
    graphics.enable = lib.mkOption {
      type = lib.types.bool;
      default = true;
      description = "Enable hardware graphics drivers (Mesa/LLVM). Disable on headless servers/WSL to save ~850 MiB.";
    };
  };
}
