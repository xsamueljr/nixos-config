# Configuración común a todos los hosts.
#
# Este archivo es sólo un barril (barrel) que compone los módulos
# temáticos de `common/`. Los hosts importan este directorio
# (`../../common`) y reciben exactamente la misma configuración
# que antes del refactor.
{ ... }:

{
  imports = [
    ./boot.nix
    ./nix.nix
    ./locale.nix
    ./networking.nix
    ./desktop.nix
    ./audio.nix
    ./user.nix
    ./virtualisation.nix
    ./packages.nix
    ./programs.nix
    ./android-dev.nix
  ];
}
