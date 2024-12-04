{pkgs, config,...}: 
{
  home.packages = [
    pkgs.nerdfonts
  ];

  fonts.fontconfig = {
    enable = true;
    #defaultFonts = {
    #  monospace = "FiraCode Nerd Font";
    #};
  };
}
