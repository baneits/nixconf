{
  pkgs,
  lib,
  config,
  ...
}: let
  steam-with-pkgs = pkgs.steam.override {
    extraPkgs = pkgs:
      with pkgs; [
        xorg.libXcursor
        xorg.libXi
        xorg.libXinerama
        xorg.libXScrnSaver
        libpng
        libpulseaudio
        libvorbis
        stdenv.cc.cc.lib
        libkrb5
        keyutils
        gamescope
      ];
  };

  # monitor = lib.head (lib.filter (m: m.primary) config.monitors);
  steam-session = let
    gamescope = lib.concatStringsSep " " [
      (lib.getExe pkgs.gamescope)
      # "--output-width ${toString monitor.width}"
      "--output-width 1920"
      # "--output-height ${toString monitor.height}"
      "--output-height 1080"
      # "--framerate-limit ${toString monitor.refreshRate}"
      "--framerate-limit 60"
      # "--prefer-output ${monitor.name}"
      "--prefer-output eDP-1"
      "--adaptive-sync"
      "--expose-wayland"
      "--hdr-enabled"
      "--steam"
    ];
    steam = lib.concatStringsSep " " [
      "steam"
      "steam://open/bigpicture"
    ];
  in
    pkgs.writeTextDir "share/wayland-sessions/steam-sesson.desktop" # ini
    
    ''
      [Desktop Entry]
      Name=Steam Session
      Exec=${gamescope} -- ${steam}
      Type=Application
    '';
in {
  home.packages = [
    steam-with-pkgs
    steam-session
    pkgs.gamescope
    pkgs.protontricks
  ];
  # uncomment when impermanence is added
  # home.persistence = {
  #   "/persist/${config.home.homeDirectory}" = {
  #     allowOther = true;
  #     directories = [
  #       {
  #         directory = ".factorio";
  #         method = "bindfs";
  #       }
  #       ".local/share/Steam"
  #     ];
  #   };
  # };
}
