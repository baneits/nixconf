{
  pkgs,
  config,
  ...
}: {
  imports = [
    ./font.nix
    ./pavucontrol.nix
    ./playerctl.nix
    # ./qt.nix
    ./vesktop.nix
  ];

  home.packages = [pkgs.libnotify pkgs.brightnessctl];

  xdg.portal.enable = true;
}
