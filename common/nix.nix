{ ... }:

{
  # pa no llenar el disco
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 7d";
  };

  # nix moderno
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  nixpkgs.config.allowUnfree = true;

  # DO NOT CHANGE THIS VALUE
  system.stateVersion = "25.11";
}
