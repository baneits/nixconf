{
  pkgs,
  ...
} : {

  environment.systemPackages = with pkgs; [
    pkgs.wine
  
  ];

}
