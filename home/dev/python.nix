{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.my.dev.python;
in
{
  options.my.dev.python.enable = lib.mkEnableOption "Python";

  config = lib.mkIf cfg.enable {
    home.packages = with pkgs; [
      python314
      python314Packages.flake8
      pypy3
      mypy
      uv
      ruff
      ty
    ];
  };
}
