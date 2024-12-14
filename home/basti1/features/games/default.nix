{
  pkgs, 
  config, 
  ...
}: {
  imports = [
    # ./steam.nix
    ./prism-launcher.nix
    ./mangohud.nix
  ];
  home = {
    # package for steam
    # packages = with pkgs; [gamescope];
  };
}
