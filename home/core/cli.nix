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
    home.packages =
      with pkgs;
      [
        tmux
        github-cli
        pre-commit
      ]
      # Neovim provides the `vim` command when it is enabled.
      ++ lib.optional (!config.my.nixvim.enable) vim;
  };
}
