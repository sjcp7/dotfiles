# What Hyprland and Sway share: bar, launcher, notifications, small tools.
{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.my.wayland;

  # Select an area; it goes to the clipboard and to ~/Pictures.
  screenshot = pkgs.writeShellApplication {
    name = "screenshot";
    runtimeInputs = with pkgs; [
      grim
      slurp
      wl-clipboard
    ];
    text = ''
      mkdir -p ~/Pictures
      area=$(slurp)
      grim -g "$area" - | tee ~/Pictures/"$(date +%Y-%m-%d_%H-%M-%S)".png | wl-copy --type image/png
    '';
  };
in
{
  # Turned on by the hyprland and sway modules.
  options.my.wayland.enable = lib.mkEnableOption "the shared desktop tools";

  config = lib.mkIf cfg.enable {
    home.packages = with pkgs; [
      btop # processes
      libnotify # notify-send
      wiremix # sound
      yazi # files
      screenshot
      wl-clipboard
      xdg-utils
    ];

    programs.fuzzel.enable = true;
    programs.foot.enable = true;
    services.mako = {
      enable = true;
      settings.default-timeout = 5000;
    };

    programs.waybar = {
      enable = true;
      systemd.enable = true;
      settings.main = {
        height = 28;
        spacing = 12;
        # Each desktop shows its own workspaces and ignores the other's.
        modules-left = [
          "hyprland/workspaces"
          "sway/workspaces"
        ];
        modules-center = [ "clock" ];
        modules-right = [
          "cpu"
          "memory"
          "disk"
          "pulseaudio"
          "tray"
        ];
        clock.format = "{:%a %d %b  %H:%M}";
        cpu.format = "cpu {usage}%";
        memory.format = "mem {percentage}%";
        disk.format = "disk {percentage_used}%";
        pulseaudio = {
          format = "vol {volume}%";
          format-muted = "muted";
          on-click = "foot wiremix";
        };
      };
    };
  };
}
