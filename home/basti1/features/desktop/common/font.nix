{
  pkgs, 
  config,
  ...
}: {
  
  home.packages = with pkgs; [
    fira-code
    fira-code-symbols
    fira-code-nerdfont
    font-manager
    font-awesome_5
    noto-fonts
    noto-fonts-color-emoji
  ];

  fonts.fontconfig = {
    enable = true;
    #defaultFonts = {
    #  monospace = "FiraCode Nerd Font";
    #};
  };
}
