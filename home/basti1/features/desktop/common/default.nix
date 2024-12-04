{pkgs, config, ...}: {
  imports = [
    ./font.nix
    ./playerctl.nix
    ./vesktop.nix
  ];

  home.packages = [pkgs.libnotify pkgs.brightnessctl];

  xdg.portal.enable = true;
}
