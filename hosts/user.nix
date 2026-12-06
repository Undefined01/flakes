{
  lib,
  config,
  inputs,
  customLib,
  hostMeta,
  isLinux,
  isDarwin,
  ...
}:

let
  inherit (lib)
    mkDefault
    mkEnableOption
    mkIf
    mkMerge
    mkOption
    types
    ;

  homeManagerModule =
    if isDarwin then
      inputs.home-manager.darwinModules.home-manager
    else
      inputs.home-manager.nixosModules.home-manager;

  userOptions =
    { name, ... }:
    {
      options = {
        name = mkOption {
          type = types.str;
          default = name;
          example = "lh";
          description = "User name for this host.";
        };

        authorizedKeys = mkOption {
          type = types.listOf types.str;
          default = [ ];
          description = "SSH public keys for the user.";
        };

        hashedPassword = mkOption {
          type = types.nullOr types.str;
          default = null;
          description = "Hashed password for the user on Linux hosts (prefer hashedPasswordFile with sops-nix).";
        };

        hashedPasswordFile = mkOption {
          type = types.nullOr types.path;
          default = null;
          description = "Path to a file containing the user's hashed password (e.g. from sops-nix).";
        };

        homeConfiguration = mkOption {
          type = types.nullOr types.path;
          default = null;
          example = "./home.nix";
          description = "Path to the Home Manager configuration for this user.";
        };
      };
    };
in
{
  imports = [
    homeManagerModule
  ];

  options = {
    custom.system.users = mkOption {
      type = types.attrsOf (types.submodule userOptions);
      default = { };
      description = "User definitions for this host.";
    };
  };

  config = lib.mkMerge [
    {
      home-manager = {
        useUserPackages = true;
        backupFileExtension = "hm-backup";
        extraSpecialArgs = {
          inherit
            inputs
            customLib
            isLinux
            isDarwin
            hostMeta
            ;
        };
      };
    }

    (lib.optionalAttrs isLinux {
      users = {
        mutableUsers = false;
      };
    })

    {
      users = lib.mkMerge (
        map (cfg: {
          groups.${cfg.name} = { };
          users.${cfg.name} = {
            home = lib.mkDefault (if isDarwin then "/Users/${cfg.name}" else "/home/${cfg.name}");
            openssh.authorizedKeys.keys = cfg.authorizedKeys;
          }
          // lib.optionalAttrs isLinux (
            {
              isNormalUser = true;
              group = cfg.name;
              extraGroups = [
                "wheel"
                "users"
              ];
            }
            // lib.optionalAttrs (cfg.hashedPassword != null) {
              inherit (cfg) hashedPassword;
            }
            // lib.optionalAttrs (cfg.hashedPasswordFile != null) {
              inherit (cfg) hashedPasswordFile;
            }
          );
        }) (builtins.attrValues config.custom.system.users)
      );
      home-manager.users = lib.mkMerge (
        map (
          cfg:
          lib.mkIf (cfg.homeConfiguration != null) {
            ${cfg.name} = {
              imports = [
                (customLib.fromFlakeRoot "home")
                cfg.homeConfiguration
              ];
            };
          }
        ) (builtins.attrValues config.custom.system.users)
      );
    }
  ];
}
