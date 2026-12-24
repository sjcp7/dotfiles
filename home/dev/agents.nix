{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.my.dev.agents;
in
{
  options.my.dev.agents.enable = lib.mkEnableOption "coding agents and local models";

  config = lib.mkIf cfg.enable {
    home.packages = with pkgs; [
      claude-code
      codex
      opencode
      ollama
    ];
  };
}
