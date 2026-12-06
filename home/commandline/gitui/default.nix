{ config, lib, ... }:

{
  config =
    lib.mkIf
      (
        config.custom.home.stacks.commandline.git.enable
        && config.custom.home.stacks.commandline.git.ui == "gitui"
      )
      {
        programs.gitui = {
          enable = true;
        };
      };
}
