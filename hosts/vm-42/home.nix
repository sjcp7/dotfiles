# The 42 VM: home switches. The desktop is turned on in system.nix.
{
  my = {
    cli.enable = true;
    direnv.enable = true;
    ghostty.enable = true;
    git = {
      enable = true;
      email = "samupedr@student.42luanda.com";
    };
    nixvim.enable = true;
    theme.enable = true;
    tmux.enable = true;
    zen.enable = true;
    zsh.enable = true;

    dev = {
      c.enable = true;
      python.enable = true;
    };
  };

  # Compatibility marker, not a version to upgrade. Leave it alone.
  home.stateVersion = "26.11";
}
