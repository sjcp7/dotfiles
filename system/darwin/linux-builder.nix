# A small background VM that lets the Mac build Linux systems.
{ config, lib, ... }:
let
  cfg = config.my.linuxBuilder;
in
{
  options.my.linuxBuilder.enable = lib.mkEnableOption "building Linux systems on this Mac";

  config = lib.mkIf cfg.enable {
    nix.linux-builder = {
      enable = true;
      # Run several builds at once. On a new Mac, leave `config` out for the
      # first switch: changing the builder needs a working builder.
      config.virtualisation.cores = 4;
    };
  };
}
