# Homebrew is for GUI apps. Command-line tools belong in home/.
{
  config,
  inputs,
  lib,
  user,
  ...
}:
let
  cfg = config.my.homebrew;
in
{
  imports = [ inputs.nix-homebrew.darwinModules.nix-homebrew ];

  options.my.homebrew = {
    enable = lib.mkEnableOption "Homebrew, managed by Nix";

    casks = lib.mkOption {
      type = lib.types.listOf lib.types.str;
      default = [ ];
      description = "GUI apps to install. Apps removed from this list are uninstalled.";
    };
  };

  config = lib.mkIf cfg.enable {
    # Installs Homebrew itself.
    nix-homebrew = {
      enable = true;
      inherit user;

      # Taps come from flake.lock, so `brew tap` is disabled.
      mutableTaps = false;
      taps = {
        "homebrew/homebrew-core" = inputs.homebrew-core;
        "homebrew/homebrew-cask" = inputs.homebrew-cask;
      };
    };

    # Decides what Homebrew installs.
    homebrew = {
      enable = true;
      taps = builtins.attrNames config.nix-homebrew.taps;
      inherit (cfg) casks;

      onActivation = {
        # Uninstall apps missing from the list, but keep their settings.
        # ("zap" would delete those too.)
        cleanup = "uninstall";

        # A rebuild should not update apps. Use `make apps` for that.
        autoUpdate = false;
        upgrade = false;
      };
    };
  };
}
