{
  pkgs,
  inputs,
  ...
}:
{
  programs.steam.enable = true;

  # nix-search-tv: Fuzzy search for Nix packages, options, and home-manager
  # Barebones: just add to environment.systemPackages
  environment.systemPackages = with pkgs; [
    nix-search-tv
  ];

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

      # Librerías para apps tipo Electron/Chromium (GTK, GLib, audio, etc.)
      # Requeridas por LocalMaxxer (https://localmaxxer.org/)
      glib
      nspr
      atk
      at-spi2-core
      cups
      dbus
      cairo
      gtk3
      pango
      libxcomposite
      libxrandr
      libgbm
      libxcb
      libxkbcommon
      udev
      alsa-lib

      # LSPs de Zed
      keyutils
      libgcc.lib
    ];
  };
}
