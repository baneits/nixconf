# hyprland.nix
{pkgs, inputs, ...}:

{
  # Enabling hyprland
  programs.hyprland = {
    enable = true;
    xwayland.enable = true;
  };
  
  environment.systemPackages = [
    # The bar
    pkgs.waybar
    # pkgs.eww # this is an alternative to waybar

    # notifiaction daemon
    pkgs.dunst
    pkgs.libnotify

    # The wallpaper daemon
    pkgs.swww

    # terminal emulator
    pkgs.kitty # hyprland default terminal
  
    # the app launcher
    pkgs.rofi-wayland

    # network manager
    pkgs. networkmanagerapplet
  ];
  
  # The portal application
  xdg.portal.enable = true;
  xdg.portal.extraPortals = [ pkgs.xdg-desktop-portal-gtk ];

  # Enable sound with pipewire
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    # jack.enable = true;
  };

  # Temporary -> to be moved into the file used to configure graphics
  hardware = {
    graphics.enable = true;

    # needed if the computer use a nvidia dGPU
    nvidia.modesetting.enable = true;
  };
}
