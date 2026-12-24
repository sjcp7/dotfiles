# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ inputs, config, pkgs, pkgs-stable, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
      ../common/stylix.nix
    ];

  # Bootloader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.extraModulePackages = with config.boot.kernelPackages; [ apfs ];

  networking.hostName = "tsuki"; # Define your hostname.
  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Enable networking
  networking.networkmanager.enable = true;

  # Set your time zone.
  time.timeZone = "Africa/Luanda";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";

  # Enable the X11 windowing system.
  services.xserver.enable = true;

  # Enable the GNOME Desktop Environment.
  services.displayManager.gdm.enable = true;
  services.desktopManager.gnome.enable = true;

  # Configure keymap in X11
  services.xserver = {
    xkb.layout = "us";
    xkb.variant = "altgr-intl";
  };

  # Enable CUPS to print documents.
  services.printing.enable = true;

  # Enable sound with pipewire.
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    # If you want to use JACK applications, uncomment this
    #jack.enable = true;

    # use the example session manager (no others are packaged yet so this is enabled by default,
    # no need to redefine it in your config for now)
    #media-session.enable = true;
  };

  # iOS stuff
  services.usbmuxd.enable = true;

  # Enable touchpad support (enabled default in most desktopManager).
  # services.xserver.libinput.enable = true;

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.samuka = {
    isNormalUser = true;
    description = "Samuel";
    extraGroups = [ "networkmanager" "wheel" "adbusers" "plugdev" "mysql" "libvirtd" "tomcat" "ubridge" "libvirt" "kvm" "wireshark" "docker" "gns3" ];
    packages = with pkgs; [
    #  thunderbird
    ];
  };


  # Install firefox.
  programs.firefox.enable = true;

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;
  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  nix.settings.auto-optimise-store = true;
  nix.gc = {
    automatic = true;
    dates = "daily";
    options = "--delete-older-than 10d";
  };

  system.autoUpgrade = {
    enable = true;
    flake = inputs.self.outPath;
    flags = [
      "--print-build-logs"
    ];
    dates = "weekly";
    randomizedDelaySec = "45min";
  };

  # Ozone support (Wayland) for Chromium based apps, including Electron apps
  environment.sessionVariables.NIXOS_OZONE_WL = "1";

  # List packages installed in system profile. To search, run:
  # $ nix search wget
  hardware.graphics.enable32Bit = true;
  environment.systemPackages = with pkgs; [
     ntfs3g exfat unzip unrar p7zip gparted busybox
     apfs-fuse libimobiledevice ifuse
     
     man-pages

     gnome-tweaks gnomeExtensions.paperwm gnomeExtensions.user-themes gruvbox-gtk-theme gruvbox-plus-icons

     # soulseekqt nicotine-plus

     brave chromium

     vim vscode-fhs git
     libreoffice
     transmission_4 transmission_4-gtk
     discord telegram-desktop spotify
     wget vlc

     # lutris bottles
     vulkan-loader wineWow64Packages.full 
     
     gcc gnumake gdb mpi jetbrains.clion

     # rustc rustfmt cargo rust-analyzer
     rustup
     # apparently u only need to install opam
     opam 

     # ocaml dune_3 ocamlPackages.core ocamlPackages.core_bench ocamlPackages.odoc ocamlPackages.ounit2
     # ocamlPackages.qcheck ocamlPackages.bisect_ppx ocamlPackages.menhir ocamlPackages.ocaml-lsp
     # ocamlformat ocamlPackages.ocamlformat-rpc-lib ocamlPackages.findlib ocamlPackages.utop 
     
     
     jdk # jdk8 
     netbeans jetbrains.idea jflap  gradle
     # android-studio android-tools android-udev-rules

     kotlin kotlin-language-server kotlin-native

     # racket mitscheme

     # ruby_3_2 ruby-lsp rubyfmt

     # elixir elixir_ls erlang erlang-ls

     # clojure clojure-lsp boot

     # ghc haskell-language-server stack

     nodejs_24 typescript postman pnpm

     python314 

     pypy3 pre-commit

     go gotools 
     
     distrobox sqlite sqlite-jdbc sqlitebrowser dbeaver-bin mysql_jdbc # jetbrains.datagrip

     plantuml graphviz

     # ciscoPacketTracer8

     dotnet-sdk dotnet-runtime dotnet-aspnetcore mono msbuild sqlcmd dotnetPackages.Nuget
     jetbrains.rider
     home-manager
     wl-clipboard
     # openvpn networkmanager-openvpn
     foliate
     opencode
     ghostty
     code-cursor
     antigravity-fhs
     docker-compose
     windsurf
     cpeditor
     atop btop htop
     bruno
     xhost
     ansible
   ];

   # services.ollama.enable = true;

  nixpkgs.config.permittedInsecurePackages = [
   "dotnet-sdk-6.0.428"
   "dotnet-runtime-6.0.36"
  ];

  # this is needed to set up usb debugging in android studio
  # services.udev.packages = with pkgs; [ android-udev-rules ];

  virtualisation.libvirtd = {
    enable = true;
    /*qemu = {
      package = pkgs.qemu_kvm;
      swtpm.enable = true;
      ovmf.enable = true;
      ovmf.packages = [ pkgs.OVMFFull.fd ];
    };*/
  };

  programs.virt-manager.enable = true;
  programs.dconf.enable = true; # needed by virt-manager

/*  virtualisation.virtualbox = {
    host = {
      enable = true;
      enableExtensionPack = true;
    };

    guest = {
      enable = true;
      dragAndDrop = true;
      clipboard = true;
    };
  };
  users.extraGroups.vboxusers.members = [ "samuka" ]; */

#  programs.openvpn3.enable = true;

  # for distrobox
#  virtualisation.podman = {
#    enable = true;
#    # dockerCompat = true;
#    defaultNetwork.settings.dns_enabled = true;
#  };
  virtualisation.docker = {
    enable = true;
  };

  # bridge networking
  networking = {
    # macvtap won't work with wifi, see the link below
    # interfaces.wlp0s20f3.useDHCP = true;

    # useDHCP = false;
    #bridges.br0.interfaces = [ "enp4s0" ];
    #interfaces.br0.useDHCP = true;
    #interfaces.enp4s0.useDHCP = false;       # br0 takes over DHCP
    firewall.allowedTCPPorts = [ 8080 80 22 ];
    # nftables.enable = true;
    # nftables.ruleset = ''
    #   table ip my_nat {
    #     chain prerouting {
    #       type nat hook prerouting priority dstnat; policy accept;
    #       iifname "enp4s0" tcp dport 8080 dnat to 192.168.122.50:8080
    #     }
    #     chain postrouting {
    #       type nat hook postrouting priority srcnat; policy accept;
    #       oifname "enp4s0" masquerade
    #     }
    #   }
    # '';
    nat = {
      enable = true;
      internalInterfaces = ["virbr0"]; # Default libvirt NAT network
      externalInterface = "enp4s0";  # Replace with your host network interface
      forwardPorts = [
        {
          sourcePort = 8080;
          destination = "192.168.122.50:8080"; # VM Guest IP and port
          proto = "tcp";
        }
      ];
    };
  };

  # for wifi bridge networking
  # doesn't work: https://wiki.libvirt.org/Networking.html#bridged-networking-aka-shared-physical-device
  # systemd.network.enable = true;
  # boot.extraModprobeConfig = "options macvlan bridge_iptables=0";

  # systemd.network.netdevs."10-macvtap0" = {
  #   netdevConfig = {
  #     Kind = "macvtap";
  #     Name = "macvtap0";
  #   };
  #   macvtapConfig.Mode = "bridge";
  # };
  # 
  # systemd.network.networks."10-macvtap0" = {
  #   matchConfig.Name = "macvtap0";
  #   linkConfig.RequiredForOnline = "no";
  # };

  # systemd.network.wait-online.ignoredInterfaces = [ "macvtap0" ];
  # systemd.network.wait-online.enable = false;

  fonts.packages = with pkgs; [
    roboto 
    # helvetica-neue-lt-std
    corefonts
    noto-fonts
    noto-fonts-cjk-sans
    noto-fonts-cjk-serif
    noto-fonts-color-emoji
  ];

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  # List services that you want to enable:

  # Enable the OpenSSH daemon.
  # services.openssh.enable = true;

  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;
  # necessary for gsconnect/kdeconnect through home manager
  # networking.firewall = rec {
  #  allowedTCPPortRanges = [ { from = 1714; to = 1764; }];
  #  allowedUDPPortRanges = allowedTCPPortRanges;
  #  allowedTCPPorts = [ 1935 80 8080 3000 8081 3001 ];
  #  allowedUDPPorts = [ 1935 80 8080 ];
  # };

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "24.05"; # Did you read the comment?
}
