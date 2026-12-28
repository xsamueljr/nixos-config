{
  description = "A very basic flake";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";
    nixpkgs-unstable.url = "github:nixos/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      self,
      nixpkgs,
      nixpkgs-unstable,
      home-manager,
      ...
    }@inputs:
    let
      system = "x86_64-linux";
    in
    {
      nixosConfigurations = {
        nixos-laptop = nixpkgs.lib.nixosSystem {
          specialArgs = {
            inherit inputs;
            nixpkgs-unstable-url = nixpkgs-unstable.url;
            hostType = "laptop";
          };
          modules = [
            ./hosts/laptop/configuration.nix
            ./common/default.nix
          ];
        };

        nixos-desktop = nixpkgs.lib.nixosSystem {
          specialArgs = {
            inherit inputs;
            nixpkgs-unstable-url = nixpkgs-unstable.url;
            hostType = "desktop";
          };
          modules = [
            ./hosts/desktop/configuration.nix
            ./common/default.nix
          ];
        };
      };
    };
}
