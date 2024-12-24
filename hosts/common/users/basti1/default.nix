{
  config, 
  inputs,
  pkgs,
  ...
}: 
let 
  # change "username" accordingly
  username = "basti1";
in {
  
  imports = [
   ../defaultUser.nix
  ];

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.${username} = {
    isNormalUser = true;
    description = "Bastien";
    shell = pkgs.zsh;
    extraGroups = [
      "networkmanager"
      "wheel" 
    ];
    packages = [pkgs.home-manager];
  };
  
  # Uncomment this line and the one in defaultUser.nix to use home-manager as a NixOS module
  # home-manager.users.${username} = import ../../../../home/${username}/${config.networking.hostName}.nix;

  security.pam.services.swaylock = {};
}
