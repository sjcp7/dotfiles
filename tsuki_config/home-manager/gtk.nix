{ pkgs, ... }:

{
  gtk = {
    enable = true;
    
    theme = {
      name = "Gruvbox-Dark-B"; # Or "Gruvbox-Light" depending on preference
      package = pkgs.gruvbox-gtk-theme;
    };

    iconTheme = {
      name = "Gruvbox-Plus-Dark";
      package = pkgs.gruvbox-plus-icons;
    };

    cursorTheme = {
      name = "capitaine-cursors-gruvbox";
      package = pkgs.capitaine-cursors-themed;
    };

    # Force GTK 4 apps to respect the theme (standard for modern environments)
    gtk3.extraConfig = {
      gtk-application-prefer-dark-theme = 1;
    };
    gtk4.theme = null;
    gtk4.extraConfig = {
      gtk-application-prefer-dark-theme = 1;
    };
  };

  # Optional: Environment variable to help some apps find the theme
  home.sessionVariables = {
    GTK_THEME = "Gruvbox-Dark-B";
  };
}
