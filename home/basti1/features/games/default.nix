{
  pkgs, 
  config, 
  ...
}: {
  imports = [
    ./ankama-launcher.nix
    # ./steam.nix
    ./prism-launcher.nix
    ./mangohud.nix
  ];
  home = {
    # package for steam
    # packages = with pkgs; [gamescope];
  };

  games.ankama.enable = true;
}
