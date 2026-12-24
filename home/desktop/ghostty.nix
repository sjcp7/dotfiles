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

  # Colours and fonts come from theme.nix.
  config = lib.mkIf cfg.enable {
    programs.ghostty = {
      enable = true;

      # On macOS the app is a Homebrew cask; Nix only writes its config.
      package = if pkgs.stdenv.hostPlatform.isDarwin then null else pkgs.ghostty;

      settings = {
        window-padding-x = 8;
        window-padding-y = 8;
      };
    };
  };
}
