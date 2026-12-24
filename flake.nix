{
  description = "Lovely nix-darwin system flake";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    nixpkgs-stable.url = "github:NixOS/nixpkgs/nixos-26.05";
    nix-darwin.url = "github:nix-darwin/nix-darwin/master";
    nix-darwin.inputs.nixpkgs.follows = "nixpkgs";
#    mac-app-util.url = "github:hraban/mac-app-util";
    nix-homebrew.url = "github:zhaofengli/nix-homebrew";
    home-manager.url = "github:nix-community/home-manager";

    # Optional: Declarative tap management
    homebrew-core = {
      url = "github:homebrew/homebrew-core";
      flake = false;
    };
    homebrew-cask = {
      url = "github:homebrew/homebrew-cask";
      flake = false;
    };
  };

  outputs = inputs@{ self, nix-darwin, nix-homebrew, homebrew-core, homebrew-cask, home-manager,  nixpkgs, nixpkgs-stable }:
  let
    configuration = { pkgs, ... }: {
      # List packages installed in system profile. To search by name, run:
      # $ nix-env -qaP | grep wget
      environment.systemPackages = with pkgs; [ 
        vim
        git
        opencode
        nodejs_24
        openjdk
        gradle
        maven
        python314
        python314Packages.flake8
        pypy3
        mypy
        gcc
        go
        pre-commit
        codex
        claude-code
        pnpm
        norminette # 42 norminette
        tmux
        github-cli
        uv
        ruff
        ty
        ollama
      ];

      users.users.sampedro = {
        name = "sampedro";
        home = "/Users/sampedro";
      };

      system.primaryUser = "sampedro";

      system.defaults.dock.autohide = true;
      system.defaults.NSGlobalDomain.AppleInterfaceStyle = "Dark";
      
      homebrew = {
        enable = true;
        onActivation.cleanup = "zap"; # automatically clean up removed apps from the file
        onActivation.autoUpdate = true; # `brew update` on activation to refresh metadata
        onActivation.upgrade = true; # `brew upgrade` on activation to update installed casks/brews
        casks = [
          "visual-studio-code"
          "spotify"
          "brave-browser"
          # "docker-desktop"
          "orbstack"
          "bruno" # postman replacement
          "whatsapp"
          "epic-games"
          "utm"
          # "ghostty"
          "iterm2"
          "datagrip"
          "intellij-idea"
          "cursor"
          "firefox"
          "google-chrome"
          "transmission"
          "balenaetcher"
          "discord"
          "claude"
        ];
        
        brews = [
          # "mas" # mac app store cli utility
        ];
       };

      # Necessary for using flakes on this system.
      nix.settings.experimental-features = "nix-command flakes";

      nixpkgs.config.allowUnfree = true;

      # Enable alternative shell support in nix-darwin.
      # programs.fish.enable = true;

      # Set Git commit hash for darwin-version.
      system.configurationRevision = self.rev or self.dirtyRev or null;

      # Used for backwards compatibility, please read the changelog before changing.
      # $ darwin-rebuild changelog
      system.stateVersion = 6;

      # The platform the configuration will be used on.
      nixpkgs.hostPlatform = "aarch64-darwin";
    };
  in
  {
    # Build darwin flake using:
    # $ darwin-rebuild build --flake .#murasak
    darwinConfigurations."murasaki" = nix-darwin.lib.darwinSystem {
      modules = [ 
        configuration 
#        mac-app-util.darwinModules.default

        nix-homebrew.darwinModules.nix-homebrew
        {
          nix-homebrew = {
            # Install Homebrew under the default prefix
            enable = true;

            # Apple Silicon Only: Also install Homebrew under the default Intel prefix for Rosetta 2
            enableRosetta = true;

            # User owning the Homebrew prefix
            user = "sampedro";

            # Optional: Declarative tap management
            taps = {
              "homebrew/homebrew-core" = homebrew-core;
              "homebrew/homebrew-cask" = homebrew-cask;
            };

            # Optional: Enable fully-declarative tap management
            #
            # With mutableTaps disabled, taps can no longer be added imperatively with `brew tap`.
            mutableTaps = false;
          };
        }
        # Optional: Align homebrew taps config with nix-homebrew
        ({config, ...}: {
          homebrew.taps = builtins.attrNames config.nix-homebrew.taps;
        })

        home-manager.darwinModules.home-manager
        {
          home-manager.useGlobalPkgs = true;
          home-manager.useUserPackages = true;
          home-manager.extraSpecialArgs = { inherit inputs; };
          home-manager.users.sampedro = import ./home.nix;
        }
      ];
    };
  };
}
