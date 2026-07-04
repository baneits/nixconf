{
  # Bluetooth GUI: blueman. Declared with home-manager
  hardware.bluetooth = {
    enable = true;
    powerOnBoot = false;
    settings = {
      General = {
        Name = "Nitro5";
      };
    };
  };
}
