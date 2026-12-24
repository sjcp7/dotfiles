# The plainer desktop. Keep the shortcuts in step with hyprland/hyprland.lua.
{ config, lib, ... }:
let
  cfg = config.my.sway;
  mod = "Mod4";
  workspaces = map toString (lib.range 1 9);
in
{
  # Turned on by my.desktop.sway in system/nixos/desktop.nix.
  options.my.sway.enable = lib.mkEnableOption "the Sway settings";

  config = lib.mkIf cfg.enable {
    my.wayland.enable = true;

    wayland.windowManager.sway = {
      enable = true;
      package = null; # NixOS installs Sway itself

      config = {
        modifier = mod;
        bars = [ ]; # waybar starts on its own
        gaps.inner = 8;
        gaps.smartGaps = true;
        window.titlebar = false;
        floating.modifier = mod;

        input."type:keyboard" = {
          xkb_layout = "us";
          xkb_variant = "altgr-intl";
        };

        keybindings = {
          # Programs
          "${mod}+Return" = "exec ghostty";
          "${mod}+Shift+Return" = "exec foot"; # backup terminal: works without 3D
          "${mod}+d" = "exec fuzzel";
          "${mod}+b" = "exec xdg-open https://";
          "${mod}+e" = "exec foot yazi";
          "${mod}+a" = "exec foot wiremix";
          "${mod}+Shift+s" = "exec screenshot";
          "${mod}+Shift+e" = "exit";

          # Windows
          "${mod}+q" = "kill";
          "${mod}+f" = "fullscreen toggle";
          "${mod}+v" = "floating toggle";

          # Focus with h j k l, move with Shift
          "${mod}+h" = "focus left";
          "${mod}+j" = "focus down";
          "${mod}+k" = "focus up";
          "${mod}+l" = "focus right";
          "${mod}+Shift+h" = "move left";
          "${mod}+Shift+j" = "move down";
          "${mod}+Shift+k" = "move up";
          "${mod}+Shift+l" = "move right";
        }
        // lib.mergeAttrsList (
          map (n: {
            "${mod}+${n}" = "workspace number ${n}";
            "${mod}+Shift+${n}" = "move container to workspace number ${n}";
          }) workspaces
        );
      };
    };
  };
}
