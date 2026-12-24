{ config, lib, ... }:
let
  cfg = config.my.git;
in
{
  options.my.git = {
    enable = lib.mkEnableOption "git";

    # An option, so a host can use a different address (e.g. the 42 one).
    email = lib.mkOption {
      type = lib.types.str;
      default = "redsamuel.cruz7@gmail.com";
    };
  };

  config = lib.mkIf cfg.enable {
    programs.git = {
      enable = true;
      settings = {
        user.name = "Samuel Pedro";
        user.email = cfg.email;
        core.editor = "vim";
      };
    };
  };
}
