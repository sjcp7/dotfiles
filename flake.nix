{
  description = "sampedro's machines";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

    nix-darwin = {
      url = "github:nix-darwin/nix-darwin/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nixvim = {
      url = "github:nix-community/nixvim";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    stylix = {
      url = "github:nix-community/stylix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Zen is not in nixpkgs. macOS uses the Homebrew cask instead.
    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.home-manager.follows = "home-manager";
    };

    nix-homebrew.url = "github:zhaofengli/nix-homebrew";
    homebrew-core = {
      url = "github:homebrew/homebrew-core";
      flake = false;
    };
    homebrew-cask = {
      url = "github:homebrew/homebrew-cask";
      flake = false;
    };
  };

  outputs =
    { nixpkgs, ... }@inputs:
    let
      mkDarwin = import ./lib/mk-darwin.nix { inherit inputs; };
      mkNixos = import ./lib/mk-nixos.nix { inherit inputs; };
      mkHome = import ./lib/mk-home.nix { inherit inputs; };

      vm42 =
        system:
        mkNixos "vm-42" {
          user = "samupedr";
          inherit system;
        };
      vm42Arm = vm42 "aarch64-linux";

      # The systems that get dev shells and `nix fmt`.
      forAllSystems = nixpkgs.lib.genAttrs [
        "aarch64-darwin"
        "aarch64-linux"
        "x86_64-linux"
      ];
    in
    {
      # One line per machine. The name must match a folder in hosts/.
      darwinConfigurations.murasaki = mkDarwin "murasaki" { user = "sampedro"; };

      nixosConfigurations = {
        vm-42 = vm42 "x86_64-linux"; # VirtualBox at school
        vm-42-arm = vm42Arm; # the same VM on the Mac
      };

      # Any other Linux with Nix: only the home folder.
      homeConfigurations.linux = mkHome "linux";

      # `make vm`: run the VM in a window, straight from the Mac's Nix store.
      packages.aarch64-darwin.vm-42 =
        (vm42Arm.extendModules {
          modules = [
            { virtualisation.vmVariant.virtualisation.host.pkgs = nixpkgs.legacyPackages.aarch64-darwin; }
          ];
        }).config.system.build.vm;

      # One shell per folder in templates/, used by the `dev` command.
      devShells = forAllSystems (
        system:
        builtins.mapAttrs (
          name: _:
          ((import ./templates/${name}/flake.nix).outputs { inherit nixpkgs; }).devShells.${system}.default
        ) (builtins.readDir ./templates)
      );

      # `nix fmt`
      formatter = forAllSystems (system: nixpkgs.legacyPackages.${system}.nixfmt-tree);
    };
}
