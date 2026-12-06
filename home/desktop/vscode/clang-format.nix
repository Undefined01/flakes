{
  config,
  lib,
  pkgs,
  ...
}:

{
  config = lib.mkIf config.custom.home.stacks.desktop.vscode.enable {
    programs.vscode.profiles.default = {
      extensions = with pkgs.vscode-marketplace; [
        xaver.clang-format
      ];

      userSettings = {
        "clang-format.style" =
          "{ BasedOnStyle: Google, IndentWidth: 4, IndentCaseLabels: false, AllowShortBlocksOnASingleLine: true, AllowShortIfStatementsOnASingleLine: true }";
        "clang-format.language.csharp.style" = "Microsoft";
      };
    };
  };
}
