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
    home.packages = with pkgs; [
      gcc
      norminette
    ];

    # Name and email for the 42 header plugin.
    programs.zsh.shellAliases.vim = lib.concatStringsSep " " [
      "vim"
      "--cmd \"let g:user42='samupedr'\""
      "--cmd \"let g:mail42='samupedr@student.42luanda.com'\""
    ];
  };
}
