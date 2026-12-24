{ config, pkgs, ...}: 
{
  imports = [
    ../common/stylix.nix
    ./nixvim.nix
    ./gsconnect.nix
    ./gtk.nix
  ];

  home = {
    username = "samuka";
    homeDirectory = "/home/samuka";
    stateVersion = "24.05";
  };

  programs.home-manager.enable = true;
}
