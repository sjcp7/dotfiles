{
  description = "C tools for this project";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

  outputs =
    { nixpkgs, ... }:
    let
      systems = [
        "aarch64-darwin"
        "aarch64-linux"
        "x86_64-linux"
      ];
    in
    {
      devShells = nixpkgs.lib.genAttrs systems (
        system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
        in
        {
          default = pkgs.mkShell {
            name = "c";
            packages =
              with pkgs;
              [
                norminette
                gnumake
                # readline # minishell needs this
              ]
              ++ pkgs.lib.optionals pkgs.stdenv.isLinux [
                pkgs.gdb
                pkgs.valgrind
              ];

            # Nix adds safety flags that get in the way of debugging.
            hardeningDisable = [ "all" ];
          };
        }
      );
    };
}
