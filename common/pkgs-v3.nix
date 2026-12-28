{
  inputs,
  system ? "x86_64-linux",
}:
import inputs.nixpkgs-unstable {
  inherit system;
  config = {
    allowUnfree = true;
    localSystem = {
      gcc.arch = "x86-64-v3";
      gcc.tune = "x86-64-v3";
    };
  };
}
