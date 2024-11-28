# hyprland.nix
{pkgs, lib, inputs, ...}:

{
  # Enabling hyprland
  programs.hyprland = {
    enable = true;
    package = inputs.hyprland.packages."${pkgs.system}".hyprland;
    xwayland.enable = true;
    #theme = "";
  };
  
  # Enable lock screen for hyprland
  programs.hyprlock.enable = true;

  # Log into hyprland
  # services.displayManager.sddm = {
  #  enable = true;
  #  autoNumlock = true;
  #  wayland.enable = true;
  #};

  environment.systemPackages = [
    # The bar
    pkgs.waybar
    # pkgs.eww 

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
    
    # brightnessctl 
    pkgs.brightnessctl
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
}
