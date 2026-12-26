{
  description = "Java tools for this project";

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
          default = pkgs.mkShellNoCC {
            name = "java";
            packages = with pkgs; [
              jdk25
              gradle_9 # Gradle 8 does not run on Java 25
              maven
            ];

            # For another version, change `jdk25` here and above, e.g. to jdk21.
            JAVA_HOME = pkgs.jdk25.home;
          };
        }
      );
    };
}
