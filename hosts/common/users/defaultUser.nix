# Common configuration for all hosts
{
  lib,
  inputs,
  outputs,
  ...
}: {
  imports = [
    #inputs.home-manager.nixosModules.home-manager
  ];

  #home-manager = {
  #  useUserPackages = true;
  #  extraSpecialArgs = {inherit inputs outputs;};
  #};

  nixpkgs = {
    # You can add overlays here
    overlays = [
      # Add overlays your own flake exports (from overlays and pkgs dir):
      # outputs.overlays.additions
      # outputs.overlays.modifications
      # outputs.overlays.stable-packages

      # You can also add overlays exported from other flakes:
      # neovim-nightly-overlay.overlays.default
    ];
    # Configure your nixpkgs instance
    config = {
      # Disable if you don't want unfree packages
      allowUnfree = true;
    };
  };

  nix = {
    settings = {
      experimental-features = "nix-command flakes";
    };
    # garbage collector
    gc = {
      automatic = true;
      options = "--delete-old";
    };
    optimise.automatic = true;
    registry =
      (lib.mapAttrs (_: flake: {inherit flake;}))
      ((lib.filterAttrs (_: lib.isType "flake")) inputs);
    nixPath = ["/etc/nix/path"];
  };
}

