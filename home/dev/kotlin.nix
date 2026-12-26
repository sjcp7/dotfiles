{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.my.dev.kotlin;
in
{
  # Gradle and Maven come from my.dev.java.
  options.my.dev.kotlin.enable = lib.mkEnableOption "Kotlin";

  config = lib.mkIf cfg.enable {
    home.packages = [ pkgs.kotlin ];
  };
}
