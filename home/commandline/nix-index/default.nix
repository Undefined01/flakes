{
  config,
  inputs,
  lib,
  ...
}:

{
  imports = [
    inputs.nix-index-database.homeModules.nix-index
  ];

  options.custom.home.stacks.commandline.nixIndex = {
    enable = lib.mkEnableOption "Enable nix-index with prebuilt nix-index-database.";
  };

  config = lib.mkIf config.custom.home.stacks.commandline.nixIndex.enable {
    # Prebuilt weekly nix-index database + comma (no manual `nix-index` run needed)
    programs.nix-index = {
      enable = true;
      enableBashIntegration = true;
      enableZshIntegration = true;
      enableFishIntegration = true;
    };

    programs.nix-index-database.comma.enable = true;
  };
}
