{ config, lib, ... }:
let
  cfg = config.my.hyprland;
in
{
  # Turned on by my.desktop.hyprland in system/nixos/desktop.nix.
  options.my.hyprland.enable = lib.mkEnableOption "the Hyprland settings";

  config = lib.mkIf cfg.enable {
    my.wayland.enable = true;

    wayland.windowManager.hyprland = {
      enable = true;
      # NixOS installs Hyprland itself.
      package = null;
      portalPackage = null;

      configType = "lua";
      extraConfig = builtins.readFile ./hyprland.lua;
    };
  };
}
