{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.my.dev.sqlite;
in
{
  options.my.dev.sqlite.enable = lib.mkEnableOption "SQLite";

  config = lib.mkIf cfg.enable {
    # The version whose prompt has history and arrow keys.
    home.packages = [ pkgs.sqlite-interactive ];
  };
}
