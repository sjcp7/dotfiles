{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.my.cli;
in
{
  options.my.cli.enable = lib.mkEnableOption "everyday command-line tools";

  config = lib.mkIf cfg.enable {
    home.packages = with pkgs; [
      vim
      tmux
      github-cli
      pre-commit
    ];
  };
}
