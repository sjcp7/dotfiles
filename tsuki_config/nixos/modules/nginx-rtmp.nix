{ config, lib, pkgs, ... }:

let
  nginxRtmpModule = pkgs.fetchFromGitHub {
    owner = "sergey-dryabzhinsky";
    repo = "nginx-rtmp-module";
    rev = "v1.2.2-r1";  # or a known good commit
    sha256 = "sha256-Ncquet6mjJAgCVA7fjlY8PZ9L2XGnxwbZuh+UsFaYME="; # <- run nix-prefetch-github
  };

  nginxWithRtmp = pkgs.nginx.override {
    configureFlags = pkgs.nginx.configureFlags ++ [
      "--add-module=${nginxRtmpModule}"
    ];
  };
in {
  options.services.nginx-rtmp = {
    enable = lib.mkEnableOption "NGINX with RTMP and HLS support";
  };

  config = lib.mkIf config.services.nginx-rtmp.enable {
    services.nginx = {
      enable = true;
      package = nginxWithRtmp;
    };

    environment.systemPackages = with pkgs; [ ffmpeg ];
  };
}

