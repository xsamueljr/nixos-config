# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{
  pkgs,
  pkgs-v3,
  inputs,
  ...
}:
let
  unstable = import inputs.nixpkgs-unstable {
    system = "x86_64-linux";
    config.allowUnfree = true;
  };
  spicePkgs = inputs.spicetify-nix.legacyPackages.${pkgs.stdenv.hostPlatform.system};
in
{
  imports = [
    ./android-dev.nix
    inputs.spicetify-nix.nixosModules.spicetify
  ];

  boot.kernelPackages = pkgs.linuxPackages_6_18;

  # enable REISUB
  boot.kernel.sysctl."kernel.sysrq" = 1;

  # pa no llenar el disco
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 7d";
  };

  # Enable networking
  networking.networkmanager.enable = true;

  # nix moderno
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  # Set your time zone.
  time.timeZone = "Europe/Madrid";

  # Select internationalisation properties.
  i18n.defaultLocale = "es_ES.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "es_ES.UTF-8";
    LC_IDENTIFICATION = "es_ES.UTF-8";
    LC_MEASUREMENT = "es_ES.UTF-8";
    LC_MONETARY = "es_ES.UTF-8";
    LC_NAME = "es_ES.UTF-8";
    LC_NUMERIC = "es_ES.UTF-8";
    LC_PAPER = "es_ES.UTF-8";
    LC_TELEPHONE = "es_ES.UTF-8";
    LC_TIME = "es_ES.UTF-8";
  };

  # Enable the X11 windowing system.
  services.xserver.enable = true;

  # Enable the GNOME Desktop Environment.
  services.displayManager.gdm.enable = true;
  services.desktopManager.gnome.enable = true;

  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "es";
    variant = "";
  };

  # Configure console keymap
  console.keyMap = "es";

  # Enable CUPS to print documents.
  services.printing.enable = true;

  # Syncthing
  services.syncthing = {
    enable = true;
    openDefaultPorts = true;
    user = "samuel";
    group = "users";
    dataDir = "/home/samuel";
    configDir = "/home/samuel/.config/syncthing";
  };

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

  # Enable touchpad support (enabled default in most desktopManager).
  # services.xserver.libinput.enable = true;

  # fuente chuli
  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
  ];

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.samuel = {
    isNormalUser = true;
    description = "samuel";
    extraGroups = [
      "networkmanager"
      "wheel"
      "docker"
    ];
  };

  nixpkgs.config.allowUnfree = true;

  # In /etc/nixos/configuration.nix
  virtualisation.docker = {
    enable = true;

    rootless = {
      enable = true;
      setSocketVariable = true;
    };

    package = pkgs.docker_29;
  };

  virtualisation.libvirtd.enable = true;

  services.cloudflare-warp.enable = true;

  environment.systemPackages =
    (with pkgs; [

      # Desktop apps

      gnome-tweaks
      obsidian

      telegram-desktop

      # Development
      jdk21
      jetbrains.idea
      docker-compose
      gnome-boxes

      btop

      # gaming
      lutris
      heroic
      steam-run

      # warp
      cloudflare-warp

      # Nix-specific utilities
      nh
      nix-output-monitor
      nvd
    ])
    ++ (with pkgs.gnomeExtensions; [
      appindicator
      runcat
      blur-my-shell
    ])
    ++ (with unstable; [
      bun
      go
      opencode

      # gaming
      protonplus
    ])
    ++ (with pkgs-v3; [
      # CLI utils / apps
      wget
      curl
      aria2
      bat
      tree
      git
      micro
      openssh
      fastfetch
      zed-editor
      nil
      nixd
      ripgrep
      fd

      # Desktop apps
      vlc
      obs-studio
      vscode-fhs
      brave
      vesktop

      # To be able to live in peace
      appimage-run
      distrobox
    ]);

  programs.steam.enable = true;

  services.flatpak.enable = true;

  programs.appimage.enable = true;
  programs.appimage.binfmt = true;

  # nix-ld with common libraries so a lot of binaries work
  programs.nix-ld = {
    enable = true;
    libraries = with pkgs; [
      # Librerías base que casi todo el mundo necesita
      stdenv.cc.cc
      zlib
      fuse3
      icu
      nss
      openssl
      curl
      expat
      fontconfig
      freetype
      harfbuzz
      libpng

      # Si vas a ejecutar apps gráficas o juegos, añade estas:
      libx11
      libxcursor
      libxdamage
      libxext
      libxfixes
      libxi
      libxrender
      libxtst
      libice
      libsm
      libGL
      libpulseaudio

      vulkan-loader

      # LSPs de Zed
      keyutils
      libgcc.lib
    ];
  };

  programs.spicetify = {
    enable = true;
    enabledExtensions = with spicePkgs.extensions; [
      adblockify
      shuffle
    ];
    theme = spicePkgs.themes.starryNight;
  };

  # DO NOT CHANGE THIS VALUE
  system.stateVersion = "25.11";
}
