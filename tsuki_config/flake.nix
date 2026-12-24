{
  description = "An increasingly gnarly set of dotfiles";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    nixpkgs-stable.url = "github:nixos/nixpkgs/nixos-24.05";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nixvim = {
      url = "github:nix-community/nixvim";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    stylix.url = "github:danth/stylix";
  };

  outputs = { self, nixpkgs, nixpkgs-stable, home-manager, ... } @ inputs: 
  let
    system = "x86_64-linux";
  in
   {
    nixosConfigurations.tsuki = nixpkgs.lib.nixosSystem {
      specialArgs = {
        pkgs-stable = import nixpkgs-stable {
           inherit system;
           config.allowUnfree = true;
        };
        inherit inputs system;
      };
      modules = [ 
        ./nixos/configuration.nix 
        inputs.stylix.nixosModules.stylix
      ];
    };
    
    homeConfigurations.samuka = home-manager.lib.homeManagerConfiguration {
      pkgs = nixpkgs.legacyPackages.${system};
      modules = [ 
        ./home-manager/home.nix 
        inputs.stylix.homeModules.stylix
        inputs.nixvim.homeModules.nixvim
      ];
    };
  };
}
