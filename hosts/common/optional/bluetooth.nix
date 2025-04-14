{
  # Bluetooth GUI: blueberry. Declared with home-manager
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
