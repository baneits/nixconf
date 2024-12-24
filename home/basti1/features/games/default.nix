{
  pkgs, 
  config, 
  ...
}: {
  imports = [
    ./ankama-launcher.nix
    ./steam.nix
    ./prism-launcher.nix
    ./mangohud.nix
  ];

  games.ankama.enable = true;
}
