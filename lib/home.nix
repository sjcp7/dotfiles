# The home-manager settings every system shares.
{
  inputs,
  name,
  user,
}:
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
