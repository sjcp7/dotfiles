# MacBook Pro (M1 Pro): home switches.
{
  my = {
    cli.enable = true;
    git.enable = true;

    dev = {
      agents.enable = true;
      c.enable = true;
      go.enable = true;
      java.enable = true;
      node.enable = true;
      python.enable = true;
    };
  };

  # Compatibility marker, not a version to upgrade. Leave it alone.
  home.stateVersion = "25.11";
}
