{ config, lib, ... }:

{
  imports = [ ./nerd-font-symbols.nix ];

  options.custom.home.stacks.commandline.shell.starship = {
    enable = lib.mkEnableOption "Enable starship configuration.";
  };

  config = lib.mkIf config.custom.home.stacks.commandline.shell.starship.enable {
    programs.starship = {
      enable = true;
      enableTransience = true;
      settings = {
        add_newline = false;
        cmd_duration = {
          disabled = false;
          min_time = 500;
          show_milliseconds = true;
          show_notifications = true;
          min_time_to_notify = 60 * 1000;
          notification_timeout = 3 * 1000;
        };
        time = {
          disabled = false;
        };

        # exit code
        status = {
          disabled = false;
        };

        format = builtins.replaceStrings [ "\\\n" ] [ "" ] ''
          $username\
          $hostname\
          $localip\
          $shlvl\
          $singularity\
          $kubernetes\
          $directory\
          $vcsh\
          $fossil_branch\
          $fossil_metrics\
          $git_branch\
          $git_commit\
          $git_state\
          $git_metrics\
          $git_status\
          $hg_branch\
          $hg_state\
          $pijul_channel\
          $docker_context\
          $package\
          $c\
          $cmake\
          $cobol\
          $daml\
          $dart\
          $deno\
          $dotnet\
          $elixir\
          $elm\
          $erlang\
          $fennel\
          $fortran\
          $gleam\
          $golang\
          $guix_shell\
          $haskell\
          $haxe\
          $helm\
          $java\
          $julia\
          $kotlin\
          $gradle\
          $lua\
          $nim\
          $nodejs\
          $ocaml\
          $opa\
          $perl\
          $php\
          $pulumi\
          $purescript\
          $python\
          $quarto\
          $raku\
          $rlang\
          $red\
          $ruby\
          $rust\
          $scala\
          $solidity\
          $swift\
          $terraform\
          $typst\
          $vlang\
          $vagrant\
          $zig\
          $buf\
          $nix_shell\
          $conda\
          $meson\
          $spack\
          $memory_usage\
          $aws\
          $gcloud\
          $openstack\
          $azure\
          $nats\
          $direnv\
          $env_var\
          $mise\
          $crystal\
          $custom\
          $sudo\
          $cmd_duration\
          $jobs\
          $battery\
          $time\
          $status\
          $line_break\
          $os\
          $container\
          $netns\
          $shell\
          $character\
        '';
      };
    };

    # Transient prompt in fish: re-render with updated $time when pressing Enter.
    # Use STARSHIP_SHELL=sh so starship does not emit the fish-specific leading `\e[J`
    # (clear-to-end-of-screen), and forward $argv directly from starship's fish_prompt
    # so previous status, pipestatus, cmd_duration, and jobs are preserved.
    programs.fish.interactiveShellInit = lib.mkIf config.programs.fish.enable ''
      function starship_transient_prompt_func
          STARSHIP_SHELL=sh starship prompt $argv
      end
    '';
  };
}
