{ config, ... }:
let
  system = "x86_64-linux";
in
{
  # Set nixpkgs config options that modules can use
  # This module is imported via the NixOS module system
  # The config here is the NixOS config being built
  
  # Mark that we want unfree packages
  config.allowUnfree = true;
  
  # Set localSystem v3 arch
  # Note: this affects the NixOS config's localSystem setting
  config.localSystem = {
    gcc.arch = "x86-64-v3";
    gcc.tune = "x86-64-v3";
  };
  
  # Export pkgs-v3 - this makes it available to all modules
  # that import this file. We import nixpkgs-unstable with the same settings.
  pkgs-v3 = import nixpkgs-unstable {
    inherit system;
    # We already set allowUnfree and localSystem on the NixOS config above
    # For this import, we just need the system variable
  };
}
