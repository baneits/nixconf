{pkgs, config, ...}: {
  imports = [
    #./font.nix
    ./playerctl.nix
  ];

  home.packages = [pkgs.libnotify pkgs.brightnessctl];

  xdg.portal.enable = true;
}
