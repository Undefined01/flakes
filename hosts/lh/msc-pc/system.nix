{ hostMeta, ... }:

{
  imports = [
    ./hardware-configuration.nix

    ../base/system
  ];

  custom.system.profiles.commandline.enable = true;
  custom.system.stacks.hardware.graphics.enable = true;

  custom.system.users.${hostMeta.username} = {
    name = hostMeta.username;
    authorizedKeys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIDcTQOKYRyLoviozP5Ba6k8N+1Sn7LZ1wECHiPa2FF1V amoscr@163.com"
    ];
    homeConfiguration = ./home.nix;
  };

  hardware.facter.reportPath = ./facter.json;

  # Use the systemd-boot EFI boot loader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "Han-Work"; # Define your hostname.
  # Pick only one of the below networking options.
  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.
  networking.networkmanager.enable = true; # Easiest to use and most distros use this by default.

  custom.system.stacks.service.zerotierone.enable = true;
  custom.system.stacks.service.easytier.enable = true;
  custom.system.stacks.service.cloudflared.enable = true;
  custom.system.stacks.service.samba.enable = true;

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It's perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "23.05"; # Did you read the comment?
}
