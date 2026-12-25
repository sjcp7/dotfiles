# One theme and set of fonts for every program, applied by Stylix.
{
  config,
  inputs,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.my.theme;
  inherit (pkgs.stdenv.hostPlatform) isDarwin;

  # Only change the look of a desktop this config sets up, not Ubuntu's own.
  ownDesktop = config.my.wayland.enable;

  # The full font is 1.1 GB because it has every weight and width.
  iosevka = pkgs.runCommand "iosevka-nerd-font-basic" { } ''
    mkdir -p $out/share/fonts/truetype
    cp ${pkgs.nerd-fonts.iosevka}/share/fonts/truetype/NerdFonts/Iosevka/IosevkaNerdFont-{Regular,Italic,Bold,BoldItalic}.ttf \
      $out/share/fonts/truetype/
  '';

  # The full set includes 300 MB of Chinese, Japanese and Korean fonts.
  plex = pkgs.ibm-plex.override {
    families = [
      "sans"
      "serif"
    ];
  };
in
{
  imports = [ inputs.stylix.homeModules.stylix ];

  options.my.theme = {
    enable = lib.mkEnableOption "the shared theme and fonts";

    scheme = lib.mkOption {
      type = lib.types.str;
      default = "gruvbox-dark-medium";
      example = "catppuccin-mocha";
      description = "A theme from https://tinted-theming.github.io/tinted-gallery";
    };
  };

  config = lib.mkIf cfg.enable {
    stylix = {
      enable = true;

      # Only theme the programs listed here. By default Stylix also writes
      # files for many programs that are not installed.
      autoEnable = false;
      targets =
        lib.genAttrs
          (
            [
              "font-packages"
              "fontconfig"
              "fzf"
              "ghostty"
              "nixvim"
              "starship"
              "tmux"
            ]
            ++ lib.optionals ownDesktop [
              "foot"
              "fuzzel"
              "gtk"
              "hyprland"
              "mako"
              "sway"
              "waybar"
            ]
          )
          (_: {
            enable = true;
          });

      cursor = lib.mkIf ownDesktop {
        name = "Adwaita";
        package = pkgs.adwaita-icon-theme;
        size = 24;
      };

      overlays.enable = false; # packages are configured by the system
      base16Scheme = "${pkgs.base16-schemes}/share/themes/${cfg.scheme}.yaml";

      fonts = {
        monospace = {
          name = "Iosevka Nerd Font";
          package = iosevka;
        };
        sansSerif = {
          name = "IBM Plex Sans";
          package = plex;
        };
        serif = {
          name = "IBM Plex Serif";
          package = plex;
        };

        # macOS already has its own emoji font.
        emoji = lib.mkIf isDarwin {
          name = "Apple Color Emoji";
          package = pkgs.emptyDirectory;
        };

        # Stylix scales this by 4/3 on macOS, so this is size 15 in Ghostty.
        sizes.terminal = if isDarwin then 11.25 else 11;
      };
    };
  };
}
