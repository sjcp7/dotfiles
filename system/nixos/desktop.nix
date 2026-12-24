# The system half of the desktops. The user half is in home/desktop/.
{
  config,
  lib,
  pkgs,
  user,
  ...
}:
let
  cfg = config.my.desktop;

  # What the login screen offers. Hyprland also ships a "uwsm" entry that
  # needs extra software, so list only these.
  sessions = pkgs.runCommand "login-sessions" { } (
    ''
      mkdir -p $out
    ''
    + lib.concatMapStrings (name: ''
      cp ${config.services.displayManager.sessionData.desktops}/share/wayland-sessions/${name}.desktop $out/
    '') (lib.optional cfg.hyprland.enable "hyprland" ++ lib.optional cfg.sway.enable "sway")
  );
in
{
  options.my.desktop = {
    hyprland.enable = lib.mkEnableOption "Hyprland";
    sway.enable = lib.mkEnableOption "Sway";
  };

  config = lib.mkIf (cfg.hyprland.enable || cfg.sway.enable) {
    programs.hyprland.enable = cfg.hyprland.enable;
    programs.sway = {
      inherit (cfg.sway) enable;
      extraPackages = [ ];
    };

    # Turn on the matching home modules.
    home-manager.users.${user}.my = {
      hyprland.enable = cfg.hyprland.enable;
      sway.enable = cfg.sway.enable;
    };

    # Text login screen. F3 picks the desktop, and it remembers your choice.
    services.greetd = {
      enable = true;
      settings.default_session.command = lib.concatStringsSep " " [
        (lib.getExe pkgs.tuigreet)
        "--time --remember --remember-session"
        "--sessions ${sessions}"
      ];
    };

    # Sound
    security.rtkit.enable = true;
    services.pipewire = {
      enable = true;
      alsa.enable = true;
      pulse.enable = true;
    };

    programs.dconf.enable = true;
    environment.sessionVariables.NIXOS_OZONE_WL = "1"; # Chromium and Electron on Wayland
  };
}
