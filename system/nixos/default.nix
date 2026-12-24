{ pkgs, user, ... }:
{
  imports = [
    ./desktop.nix
    ./vm.nix
  ];

  users.users.${user} = {
    isNormalUser = true;
    extraGroups = [ "wheel" ];
    shell = pkgs.zsh;
    # Only for the first login. Change it with `passwd`.
    initialPassword = "changeme";
  };

  time.timeZone = "Africa/Luanda";
  i18n.defaultLocale = "en_US.UTF-8";

  # Keep the disk small: drop old versions, share identical files.
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 7d";
  };
  nix.optimise.automatic = true;

  boot.loader = {
    systemd-boot = {
      enable = true;
      configurationLimit = 5;
    };
    efi.canTouchEfiVariables = true;
  };
}
