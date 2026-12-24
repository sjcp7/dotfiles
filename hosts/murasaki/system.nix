# MacBook Pro (M1 Pro): system switches.
{
  my.appearance.enable = true;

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
      "utm"
      "visual-studio-code"

      # Everything else
      "claude"
      "discord"
      "epic-games"
      "spotify"
      "transmission"
      "whatsapp"
    ];
  };

  # Compatibility marker, not a version to upgrade. Leave it alone.
  system.stateVersion = 6;
}
