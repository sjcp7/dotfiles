# Builds only the home folder, for Linux systems that are not NixOS:
# mkHome "name"
#
# hosts/<name>/home.nix holds the switches. The user, home folder and processor
# type come from the machine it runs on, so one entry works everywhere. Nix only
# allows reading those with `--impure`, which the Makefile adds.
{ inputs }:

name:
let
  system = builtins.currentSystem or (throw "The ${name} home needs --impure. Use `make switch`.");
  user = builtins.getEnv "USER";
in
inputs.home-manager.lib.homeManagerConfiguration {
  pkgs = import inputs.nixpkgs {
    inherit system;
    config.allowUnfree = true;
  };

  # Extra arguments every home module can ask for.
  extraSpecialArgs = { inherit inputs user; };

  modules = [
    ../home
    ../hosts/${name}/home.nix
    (
      { pkgs, ... }:
      {
        home.homeDirectory = builtins.getEnv "HOME";

        # Makes Nix programs find the system's own files, and the other way round.
        targets.genericLinux = {
          enable = true;
          gpu.enable = false; # only graphical programs need it, and it needs sudo
        };

        nix = {
          package = pkgs.nix;
          settings.experimental-features = [
            "nix-command"
            "flakes"
          ];
        };
      }
    )
  ];
}
