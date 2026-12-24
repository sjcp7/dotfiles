# Builds a NixOS system: mkNixos "hostname" { user = "..."; system = "..."; }
#
# Same layout as mk-darwin.nix: hosts/<name>/system.nix and home.nix.
#
# hosts/<name>/hardware-<system>.nix describes the disks of an installed
# machine. `make setup` creates it. Without it, only `make vm` works.
{ inputs }:

name:
{ user, system }:

let
  inherit (inputs.nixpkgs) lib;
  hardware = ../hosts/${name}/hardware-${system}.nix;
in
lib.nixosSystem {
  # Extra arguments every system module can ask for.
  specialArgs = { inherit inputs user; };

  modules = [
    ../system/shared
    ../system/nixos
    ../hosts/${name}/system.nix
    {
      nixpkgs.hostPlatform = system;
      networking.hostName = name;
    }

    inputs.home-manager.nixosModules.home-manager
    (import ./home.nix { inherit inputs name user; })
  ]
  ++ lib.optional (builtins.pathExists hardware) hardware;
}
