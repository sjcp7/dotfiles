{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.my.ghostty;
in
{
  options.my.ghostty.enable = lib.mkEnableOption "the Ghostty terminal";

  config = lib.mkIf cfg.enable {
    home.packages = [ pkgs.nerd-fonts.iosevka ];
    fonts.fontconfig.enable = true;

    programs.ghostty = {
      enable = true;

      # On macOS the app is a Homebrew cask; Nix only writes its config.
      package = if pkgs.stdenv.hostPlatform.isDarwin then null else pkgs.ghostty;

      settings = {
        theme = "Gruvbox Dark";
        font-family = "Iosevka Nerd Font";
        font-size = 15;
        window-padding-x = 8;
        window-padding-y = 8;
      };
    };
  };
}
