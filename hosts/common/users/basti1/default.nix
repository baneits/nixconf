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

  home-manager.users.${username} = import ../../../../home/${username}/${config.networking.hostName}.nix;


}
