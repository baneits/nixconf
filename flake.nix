{
  description = "My NixOS configuration. Inspired by Vimjoyer, misterio77 and sascha koenig";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-24.11";
    nixpkgs-unstable.url = "github:nixos/nixpkgs/nixos-unstable";
    
    hardware.url = "github:nixos/nixos-hardware";

    home-manager = {
      url = "github:nix-community/home-manager/release-24.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nvf = {
      url = "github:notashelf/nvf";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    # hyprland.url = "git+https://github.com/hyprwm/Hyprland?submodules=1";
  };

  outputs = {
    self,
    nixpkgs, 
    home-manager,
    nvf,
    ...
  } @ inputs:
  let 
    inherit (self) outputs;
  in
  {
    nixosConfigurations = {
      # Laptop
      nitro5 = nixpkgs.lib.nixosSystem { 
        specialArgs = { inherit inputs outputs;};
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
          nvf.homeManagerModules.default # 'programs.nvf.*' needs to be defined
        ];
        
      };	
    };
  };
}
