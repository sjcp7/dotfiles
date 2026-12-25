# Any Linux with Nix that is not NixOS: home switches. Terminal tools only.
{
  my = {
    cli.enable = true;
    direnv.enable = true;
    git.enable = true;
    nixvim.enable = true;
    theme.enable = true;
    tmux.enable = true;
    zsh.enable = true;
  };

  # Compatibility marker, not a version to upgrade. Leave it alone.
  home.stateVersion = "26.11";
}
