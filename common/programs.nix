{
  pkgs,
  inputs,
  ...
}:
let
  spicePkgs = inputs.spicetify-nix.legacyPackages.${pkgs.stdenv.hostPlatform.system};
in
{
  imports = [
    inputs.spicetify-nix.nixosModules.spicetify
  ];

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
}
