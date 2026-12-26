{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.my.dev.java;
in
{
  options.my.dev.java.enable = lib.mkEnableOption "Java";

  config = lib.mkIf cfg.enable {
    # Also sets JAVA_HOME, which makes Gradle, Maven and Kotlin use this version.
    programs.java = {
      enable = true;
      package = pkgs.jdk25;
    };

    home.packages = with pkgs; [
      gradle_9 # Gradle 8 does not run on Java 25
      maven
    ];
  };
}
