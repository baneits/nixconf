{pkgs, ...}: {
  security.rtkit.enable = true;
  hardware.pulseaudio.enable = false;
  hardware.pulseaudio.package = pkgs.pulseaudioFull;
  services.pipewire = {
    enable = true;
    alsa.enable = true; # Makes pipewire the primary sound server
    alsa.support32Bit = true;
    pulse.enable = true;
    jack.enable = true;
  };
}
