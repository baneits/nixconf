{
  pkgs,
  ...
}: {
  virtualisation.virtualbox.host = { 
    enable = true;
    # package = pkgs.virtualbox-6.1.16; #this version is required for the seed VM
  };
  users.extraGroups.vboxusers.members = [ "basti1" ];

}
