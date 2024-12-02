{
  description = "A very basic flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-24.05";
    home-manager.url = "github:nix-community/home-manager/release-24.05";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";
    
    hyprland.url = "git+https://github.com/hyprwm/Hyprland?submodules=1";
  };

  outputs = { self, nixpkgs, home-manager, systems,... } @ inputs:
  let 
    inherit (self) outputs;
    lib = nixpkgs.lib // home-manager.lib;
  in
  {
    inherit lib;
    nixosModules = import ./modules/nixos;
    homeManagerModules = import ./modules/home-manager/default.nix;
    #homeManagerModules is used in ./home/global
    nixosConfigurations = {
      # Laptop
      nitro5 = lib.nixosSystem { 
        specialArgs = { inherit inputs outputs; };
        modules = [./hosts/nitro5/configuration.nix];
      };
    };
    
    # Standalone home-manager configuration entrypoint
    # Available through 'home-manager --flake .#your-username@your-hostname'
    homeConfigurations = {
      # Laptop
      "basti1@nitro5" = lib.homeManagerConfiguration {
        modules = [./home/nitro5.nix];
        pkgs = nixpkgs.legacyPackages.x86_64-linux;
        extraSpecialArgs = {inherit inputs outputs;};
        
      };	
    };
  };
}
