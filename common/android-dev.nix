{ ... }:
let
  pkgs-v3 = import ./pkgs-v3.nix { inherit inputs; };
in
{
  nixpkgs.config.android_sdk.accept_license = true;

  users.users.samuel.extraGroups = [
    "kvm"
    "abdusers"
  ];

  environment.systemPackages = with pkgs-v3; [
    android-studio
    android-tools
  ];
}
