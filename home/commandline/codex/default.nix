{
  config,
  pkgs,
  lib,
  ...
}:

let
  cfg = config.custom.home.stacks.commandline.codex;
  codex = pkgs.pnpmCli.override {
    name = "codex";
    npmPkgName = "@openai/codex";
  };
in
{
  options.custom.home.stacks.commandline.codex = {
    enable = lib.mkEnableOption "Enable codex.";
    manageConfig = lib.mkEnableOption "Manage ~/.codex/config.toml via mutable-home-files.";
  };

  config = lib.mkIf cfg.enable {
    home.mutableFile.".codex/config.toml" = lib.mkIf cfg.manageConfig {
      format = "toml";
      ownership = {
        default = "sealed";
        rules = [
          {
            path = [ "model" ];
            mode = "local";
          }
          {
            path = [ "model_reasoning_effort" ];
            mode = "local";
          }
          {
            path = [ "projects" ];
            mode = "local";
          }
          {
            path = [ "mcp_servers" ];
            mode = "local";
          }
          {
            path = [
              "tui"
              "model_availability_nux"
            ];
            mode = "local";
          }
        ];
      };
      layers = [
        {
          source = ./config.toml;
        }
      ];
    };

    home.packages = [
      codex
    ];
  };
}
