{ config, lib, ... }:

{
  config = lib.mkIf config.custom.system.stacks.service.ssh.enable {
    services.openssh = {
      enable = true;
      openFirewall = true;
      settings = {
        PasswordAuthentication = false;
        KbdInteractiveAuthentication = false;
        PermitRootLogin = "no";
        X11Forwarding = false;
        ClientAliveInterval = 30;
        ClientAliveCountMax = 10;
      };
    };
    services.fail2ban.enable = true;
  };
}
