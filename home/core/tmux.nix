{ config, lib, ... }:
let
  cfg = config.my.tmux;
in
{
  options.my.tmux.enable = lib.mkEnableOption "tmux";

  config = lib.mkIf cfg.enable {
    programs.tmux = {
      enable = true;
      sensibleOnTop = false;
      # Settings live in a plain file so the 42 host can use the same ones.
      extraConfig = builtins.readFile ../../portable/tmux.conf;
    };
  };
}
