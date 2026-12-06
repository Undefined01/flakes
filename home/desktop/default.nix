{
  config,
  lib,
  pkgs,
  ...
}:

let
  inherit (lib)
    mkDefault
    mkEnableOption
    mkIf
    mkOption
    types
    ;
in
{
  imports = [
    ./wezterm
    ./vscode
    ./firefox
    ./thunderbird
    ./zotero
    ./obsidian
    ./obs
    ./clash-verge-rev
    ./wpsoffice
  ];

  options.custom.home = {
    profiles.desktop = {
      enable = mkEnableOption "Enable the desktop applications home profile.";
      packages = mkOption {
        type = types.listOf types.package;
        default = with pkgs; [
          sparkle
          localsend
          qq
          wechat
        ];
        description = "Default packages for the desktop applications profile.";
      };
    };
  };

  config =
    let
      cfg = config.custom.home;
    in
    mkIf cfg.profiles.desktop.enable {
      custom.home.stacks.base.enable = mkDefault true;

      custom.home.stacks.desktop.wezterm.enable = mkDefault true;
      custom.home.stacks.desktop.vscode.enable = mkDefault true;
      custom.home.stacks.desktop.firefox.enable = mkDefault true;
      custom.home.stacks.desktop.thunderbird.enable = mkDefault true;
      custom.home.stacks.desktop.zotero.enable = mkDefault true;
      custom.home.stacks.desktop.obsidian.enable = mkDefault true;
      custom.home.stacks.desktop.obs.enable = mkDefault true;

      home.packages = cfg.profiles.desktop.packages;
    };
}
