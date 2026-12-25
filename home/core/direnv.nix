# Loads a project's tools when you enter its folder. `dev` sets a project up.
{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.my.direnv;
in
{
  options.my.direnv.enable = lib.mkEnableOption "per-project tools with direnv";

  config = lib.mkIf cfg.enable {
    programs.direnv = {
      enable = true;
      nix-direnv.enable = true; # keeps shells cached, so they load instantly
      config.global.hide_env_diff = true;
    };

    # Never commit these by accident, which matters for 42 projects.
    programs.git.ignores = [
      ".direnv/"
      ".envrc"
    ];

    home.packages = [
      (pkgs.writeShellApplication {
        name = "dev";
        runtimeInputs = [ pkgs.jq ];
        text = builtins.readFile ./dev.sh;
      })
    ];
  };
}
