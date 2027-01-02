# MacBook Pro (M1 Pro): system switches.
{
  my.appearance.enable = true;

  # Needed to build the VMs. Turn it off to free up to 3 GB of memory.
  my.linuxBuilder.enable = true;

  my.homebrew = {
    enable = true;
    casks = [
      # Browsers
      "brave-browser"
      "firefox"
      "google-chrome"
      "zen"

      # Development
      "bruno"
      "datagrip"
      "ghostty"
      "intellij-idea"
      "iterm2"
      "orbstack"
      "t3-code"
      "utm"
      "visual-studio-code"

      # Everything else
      "claude"
      "discord"
      "epic-games"
      "spotify"
      "steam"
      "transmission"
      "whatsapp"
    ];
  };

  # Compatibility marker, not a version to upgrade. Leave it alone.
  system.stateVersion = 6;
}
