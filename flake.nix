{
  description = "A very basic flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-24.05";
    home-manager.url = "github:nix-community/home-manager/release-24.05";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";
    
    hyprland.url = "git+https://github.com/hyprwm/Hyprland?submodules=1";
  };

  outputs = { self, nixpkgs, home-manager,... } @ inputs:
  let 
    inherit (self) outputs;
  in
  {  
   nixosModules = import ./modules/nixos;
   homeManagerModules = import ./modules/home-manager;

    nixosConfigurations.nitro5 = nixpkgs.lib.nixosSystem {
      specialArgs = { inherit inputs outputs; };
      modules = [./hosts/nitro5/configuration.nix];
    };
    
    # Standalone home-manager configuration entrypoint
    # Available through 'home-manager --flake .#your-username@your-hostname'
    homeConfigurations."basti1@nitro5" = home-manager.lib.homeManagerConfiguration {
        pkgs = nixpkgs.legacyPackages.x86_64-linux; # Home-manager requires 'pkgs' instance
        extraSpecialArgs = {inherit inputs outputs;};
        # > Our main home-manager configuration file <
        modules = [./home/nitro5.nix];
	
    };
  };
}
