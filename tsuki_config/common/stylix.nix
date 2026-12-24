{ pkgs, ... } :
let
  iosevka-font = {
    package = pkgs.nerd-fonts.iosevka;
    name = "Iosevka Nerd Font";
  };
in {
  stylix = {
    # enable = true;
    image = ./wall.png;
    base16Scheme = ./catppuccin-mocha.yaml;
    fonts = {
      serif = iosevka-font;

      sansSerif = iosevka-font;

      monospace = iosevka-font;

      emoji = {
        package = pkgs.noto-fonts-color-emoji;
        name = "Noto Color Emoji";
      };

      sizes = {
        applications = 11;
      };
    };
  };
}
