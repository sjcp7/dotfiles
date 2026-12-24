{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.my.dev.c;
in
{
  options.my.dev.c.enable = lib.mkEnableOption "C, including the 42 norm checker";

  config = lib.mkIf cfg.enable {
    home.packages =
      with pkgs;
      [
        gcc
        norminette
      ]
      ++ lib.optionals stdenv.hostPlatform.isLinux [
        gdb
        gnumake
        valgrind # does not support Apple Silicon
        man-pages # `man 2 read`, `man 3 printf`
        man-pages-posix
      ];
  };
}
