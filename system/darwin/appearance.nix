{ config, lib, ... }:
let
  cfg = config.my.appearance;
in
{
  options.my.appearance.enable = lib.mkEnableOption "dark mode and an auto-hiding Dock";

  config = lib.mkIf cfg.enable {
    system.defaults.dock.autohide = true;
    system.defaults.NSGlobalDomain.AppleInterfaceStyle = "Dark";
  };
}
