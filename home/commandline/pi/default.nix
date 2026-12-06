{
  config,
  pkgs,
  lib,
  ...
}:

let
  pi = pkgs.pnpmCli.override {
    name = "pi";
    npmPkgName = "@mariozechner/pi-coding-agent";
  };
in
{
  options.custom.home.stacks.commandline.pi = {
    enable = lib.mkEnableOption "Enable pi-coding-agent (pi).";
  };

  config = lib.mkIf config.custom.home.stacks.commandline.pi.enable {
    home.packages = [
      pi
    ];
  };
}
