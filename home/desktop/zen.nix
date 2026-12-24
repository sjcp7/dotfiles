{
  config,
  inputs,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.my.zen;
in
{
  # On macOS, use the "zen" cask instead.
  options.my.zen.enable = lib.mkEnableOption "the Zen browser, as the default browser";

  config = lib.mkIf cfg.enable {
    home.packages = [ inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default ];

    xdg.mimeApps = {
      enable = true;
      defaultApplications = lib.genAttrs [
        "text/html"
        "x-scheme-handler/http"
        "x-scheme-handler/https"
      ] (_: "zen-beta.desktop");
    };
  };
}
