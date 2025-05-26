{
  security.rtkit.enable = true;
  services.pulseaudio.enable = false;
  services.pipewire = {
    enable = true;
    alsa.enable = true; # Makes pipewire the primary sound server
    alsa.support32Bit = true;
    pulse.enable = true;
    jack.enable = true;
  };
}
