# Builds a NixOS system: mkNixos "hostname" { user = "..."; system = "..."; }
#
# Same layout as mk-darwin.nix: hosts/<name>/system.nix and home.nix.
{ inputs }:

name:
{ user, system }:

inputs.nixpkgs.lib.nixosSystem {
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
  ];
}
