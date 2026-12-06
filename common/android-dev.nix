{ pkgs-v3, ... }:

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
