{pkgs, ...}: {
  home.packages = with pkgs; [
    font-manager

    nerd-fonts.fira-mono
    nerd-fonts.fira-code
    nerd-fonts.symbols-only

    # Noto fonts are for foreign fonts (arabic, japanese, etc)
    noto-fonts
    noto-fonts-cjk-sans
    noto-fonts-cjk-serif
    noto-fonts-extra
    noto-fonts-color-emoji
  ];

  fonts.fontconfig = {
    enable = true;
    #defaultFonts = {
    #  monospace = "FiraCode Nerd Font";
    #};
  };
}
