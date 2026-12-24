{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.my.dev.go;
in
{
  options.my.dev.go.enable = lib.mkEnableOption "Go";

  config = lib.mkIf cfg.enable {
    home.packages = with pkgs; [
      go
    ];
  };
}
