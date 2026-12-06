{
  config,
  pkgs,
  lib,
  ...
}:

let
  # Antigravity CLI (agy) is distributed as a self-updating native binary via
  # https://antigravity.google/cli/install.sh (not published on npm/pnpm).
  # This wrapper lazily bootstraps it on first run and delegates execution.
  agy = pkgs.writeShellApplication {
    name = "agy";
    runtimeInputs = [
      pkgs.bash
      pkgs.curl
      pkgs.gnutar
      pkgs.gzip
      pkgs.coreutils
      pkgs.gnused
    ];
    text = ''
      agy_dir="''${XDG_DATA_HOME:-$HOME/.local/share}/agy/bin"
      agy_bin="$agy_dir/agy"

      if [[ ! -x "$agy_bin" ]]; then
        mkdir -p "$agy_dir"
        curl -fsSL https://antigravity.google/cli/install.sh | bash -s -- --dir "$agy_dir"
      fi

      exec "$agy_bin" "$@"
    '';
  };
in
{
  options.custom.home.stacks.commandline.agy = {
    enable = lib.mkEnableOption "Enable Antigravity CLI (agy).";
  };

  config = lib.mkIf config.custom.home.stacks.commandline.agy.enable {
    home.packages = [
      agy
    ];
  };
}
