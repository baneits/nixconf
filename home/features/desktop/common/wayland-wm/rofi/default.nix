{pkgs, ...}:
{
  programs.rofi = {
    enable = true;
    package = pkgs.rofi-wayland; 
    theme = "solarized";
  };
  # Similar result using this line
  # home.packages = with pkgs; [rofi-wayland];

  xdg.configFile."rofi/confi.rasi".source = ./config.rasi;
}
