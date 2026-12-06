{ config, lib, ... }:

{
  options.custom.home.stacks.commandline.neovim = {
    enable = lib.mkEnableOption "Enable neovim.";
    defaultEditor = lib.mkEnableOption "Make neovim the default editor.";
  };

  config = lib.mkIf config.custom.home.stacks.commandline.neovim.enable {
    programs.neovim = {
      enable = true;
      defaultEditor = config.custom.home.stacks.commandline.neovim.defaultEditor;
      viAlias = true;
      vimAlias = true;

      withRuby = false;
      withPython3 = false;
    };

    xdg.configFile = lib.mkIf (builtins.pathExists ./nvim-config) {
      nvim.source = ./nvim-config;
      # Prevent Home Manager's programs.neovim from also generating nvim/init.lua
      # (which collides with the nvim directory symlink and fails home-manager-files on Darwin).
      "nvim/init.lua".enable = lib.mkForce false;
    };
  };
}
