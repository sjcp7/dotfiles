{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.my.dev.node;
in
{
  options.my.dev.node.enable = lib.mkEnableOption "Node.js";

  config = lib.mkIf cfg.enable {
    home.packages = with pkgs; [
      nodejs_24
      pnpm
    ];
  };
}
