# Builds a macOS system: mkDarwin "hostname" { user = "username"; }
#
# hosts/<name>/system.nix holds the system switches,
# hosts/<name>/home.nix holds the home switches.
{ inputs }:

name:
{
  user,
  system ? "aarch64-darwin",
}:

inputs.nix-darwin.lib.darwinSystem {
  # Extra arguments every system module can ask for.
  specialArgs = { inherit inputs user; };

  modules = [
    ../system/shared
    ../system/darwin
    ../hosts/${name}/system.nix

    { nixpkgs.hostPlatform = system; }

    inputs.home-manager.darwinModules.home-manager
    {
      home-manager = {
        useGlobalPkgs = true;
        useUserPackages = true;
        # Move a file that is in the way aside instead of failing.
        backupFileExtension = "before-nix";
        extraSpecialArgs = { inherit inputs user; };
        users.${user}.imports = [
          ../home
          ../hosts/${name}/home.nix
        ];
      };
    }
  ];
}
