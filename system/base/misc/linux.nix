{
  config,
  lib,
  ...
}:

{
  config = lib.mkIf config.custom.system.stacks.base.misc.enable {
    time.hardwareClockInLocalTime = lib.mkDefault false;
    i18n.defaultLocale = "en_US.UTF-8";

    # Enable zram swap
    zramSwap = {
      enable = true;
      memoryPercent = 50;
    };

    # Harden sudo and firewall defaults for Linux hosts/servers
    security.sudo = {
      wheelNeedsPassword = lib.mkDefault true;
      execWheelOnly = true;
    };

    networking.firewall.enable = lib.mkDefault true;

    boot.kernel.sysctl = {
      "net.ipv4.tcp_syncookies" = 1;
      "net.ipv4.conf.all.rp_filter" = 1;
      "net.ipv4.conf.default.rp_filter" = 1;
      "net.ipv4.conf.all.accept_redirects" = 0;
      "net.ipv4.conf.default.accept_redirects" = 0;
      "net.ipv6.conf.all.accept_redirects" = 0;
      "net.ipv6.conf.default.accept_redirects" = 0;
      "net.ipv4.conf.all.send_redirects" = 0;
      "net.ipv4.conf.default.send_redirects" = 0;
    };

    # Automatically link the required libraries for non-nixpkgs programs
    programs.nix-ld.enable = true;
  };
}
