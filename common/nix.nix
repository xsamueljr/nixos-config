{ ... }:
{
  # nix moderno
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  # stateVersion is managed at the flake level, do not change here

  # pkgs-v3 is now provided by common/pkgs-v3.nix
  # nixpkgs.config.allowUnfree is no longer needed here
}
