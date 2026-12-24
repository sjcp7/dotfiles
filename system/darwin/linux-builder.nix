# A small background VM that lets the Mac build Linux systems.
{ config, lib, ... }:
let
  cfg = config.my.linuxBuilder;
in
{
  options.my.linuxBuilder.enable = lib.mkEnableOption "building Linux systems on this Mac";

  config = lib.mkIf cfg.enable {
    nix.linux-builder.enable = true;
  };
}
