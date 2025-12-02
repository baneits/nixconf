{
  description = "My NixOS configuration. Inspired by Vimjoyer, misterio77 and sascha koenig";

  # To update the system:
  # Change the version of nixpkgs and home-manager
  # run sudo nix flake update (git will not be happy if there is no sudo)
  # run sysup
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-25.11";
    nixpkgs-unstable.url = "github:nixos/nixpkgs/nixos-unstable";

    hardware.url = "github:nixos/nixos-hardware";

    home-manager = {
      url = "github:nix-community/home-manager/release-25.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = {
    self,
    nixpkgs,
    home-manager,
    ...
  } @ inputs: let
    inherit (self) outputs;
  in {
    nixosConfigurations = {
      # Laptop
      nitro5 = nixpkgs.lib.nixosSystem {
        specialArgs = {inherit inputs outputs;};
        modules = [./hosts/nitro5/configuration.nix];
      };
    };

    homeConfigurations = {
      # Laptop
      "basti1@nitro5" = home-manager.lib.homeManagerConfiguration {
        pkgs = nixpkgs.legacyPackages.x86_64-linux;
        extraSpecialArgs = {inherit inputs outputs;};
        modules = [
          ./home/basti1/nitro5.nix
        ];
      };
    };
  };
}
