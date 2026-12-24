{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.my.dev.java;
in
{
  options.my.dev.java.enable = lib.mkEnableOption "Java";

  config = lib.mkIf cfg.enable {
    home.packages = with pkgs; [
      openjdk
      gradle
      maven
    ];
  };
}
