# Loads every home module. Each one stays off until a host enables it.
{
  lib,
  pkgs,
  user,
  ...
}:
{
  imports = [
    ./core/cli.nix
    ./core/direnv.nix
    ./core/git.nix
    ./core/tmux.nix
    ./core/zsh.nix
    ./desktop/ghostty.nix
    ./desktop/hyprland
    ./desktop/sway.nix
    ./desktop/theme.nix
    ./desktop/wayland.nix
    ./desktop/zen.nix
    ./dev/agents.nix
    ./dev/c.nix
    ./dev/go.nix
    ./dev/java.nix
    ./dev/kotlin.nix
    ./dev/node.nix
    ./dev/python.nix
    ./dev/sqlite.nix
    ./nixvim
  ];

  home.username = user;
  home.homeDirectory = lib.mkDefault (
    if pkgs.stdenv.hostPlatform.isDarwin then "/Users/${user}" else "/home/${user}"
  );

  programs.home-manager.enable = true;
}
