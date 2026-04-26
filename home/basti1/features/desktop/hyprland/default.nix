{
  pkgs,
  config,
  lib,
  ...
}: {
  imports = [
    ./../common
    ./../common/wayland-wm

    ./autostart-tty1.nix
    ./keybind.nix
  ];

  xdg.portal = {
    extraPortals = [pkgs.xdg-desktop-portal-gtk];
    config.hyprland = {
      default = ["wlr" "gtk"];
    };
  };

  home.packages = with pkgs; [
    grimblast
    hyprpicker

    networkmanagerapplet
  ];

  wayland.windowManager.hyprland = {
    enable = true;
    xwayland.enable = true;
    settings = {
      exec-once = [
        "swww-daemon"
        "udiskie"
        "nm-applet --indicator"
        "waybar"
      ];

      # For monitor config see https://wiki.hyprland.org/Configuring/Monitors/
      monitor = [
        "eDP-1, 1920x1080@60.02, 0x0, 1"
        "desc:Dell Inc. DELL 2709W TR0708C30MGS, preferred, -1920x0, 1" # Screen from the JES Desk
        "desc:BNQ ZOWIE RL LCD D3J04112SL0, preferred, -1920x0, 1" # Screen from home
        "desc:AOC 27G4HA 180RAHA000929, 1920x1080@120, -1920x0, 1" # Screen from home
        # ", preferred, 1920x0, 1" # Any random monitor will be on the left of the main screen
      ];

      env = [
        # "XCURSOR_SIZE, 24"
        # "HYRPCURSOR_SIZE, 24"
        # For screenshots default folder
        "XDG_SCREENSHOTS_DIR,$HOME/Pictures/screenshots"
        "GDK_DISABLE, vulkan" # for pavucontrol to not crash on launch
      ];

      general = {
        gaps_in = 5;
        gaps_out = 20;
        border_size = 2;

        "col.active_border" = "rgba(33ccffee) rgba(00ff99ee) 45deg";
        "col.inactive_border" = "rgba(595959aa)";

        resize_on_border = false;

        allow_tearing = false;

        layout = "dwindle";
      };

      decoration = {
        rounding = 10;

        active_opacity = 1.0;
        inactive_opacity = 1.0;

        blur = {
          enabled = true;
          size = 3;
          passes = 1;

          vibrancy = 0.1696;
        };
      };

      animations = {
        enabled = true;

        bezier = [
          "easeOutQuint,0.23,1,0.32,1"
          "easeInOutCubic,0.65,0.05,0.36,1"
          "linear,0,0,1,1"
          "almostLinear,0.5,0.5,0.75,1.0"
          "quick,0.15,0,0.1,1"
        ];

        animation = [
          "global, 1, 10, default"
          "border, 1, 5.39, easeOutQuint"
          "windows, 1, 4.79, easeOutQuint"
          "windowsIn, 1, 4.1, easeOutQuint, popin 87%"
          "windowsOut, 1, 1.49, linear, popin 87%"
          "fadeIn, 1, 1.73, almostLinear"
          "fadeOut, 1, 1.49, almostLinear"
          "fade, 1, 3.03, quick"
          "layers, 1, 3.81, easeOutQuint"
          "layersIn, 1, 4, easeOutQuint, fade"
          "layersOut, 1, 1.5, linear, fade"
          "fadeLayersIn, 1, 1.79, almostLinear"
          "fadeLayersOut, 1, 1.39, almostLinear"
          "workspaces, 1, 1.94, almostLinear, fade"
        ];
      };

      dwindle = {
        pseudotile = true;
        # preserve_split = true;
      };
      master = {
        new_status = "master";
      };

      input = {
        kb_layout = "fr";
        numlock_by_default = true;
      };
      device = [
        {
          name = "logitech-ergo-m575";
          sensitivity = 0.7;
        }
      ];

      cursor = {
        no_hardware_cursors = true;
      };

      misc = {
        focus_on_activate = true;
        new_window_takes_over_fullscreen = 2;
      };

      windowrulev2 = [
        # Ignore maximize requests from apps
        "suppressevent maximize, class:.*"

        # Fix some dragging issues with XWayland
        "nofocus,class:^$,title:^$,xwayland:1,floating:1,fullscreen:0,pinned:0"
      ];

      bind = let
        grimblast = lib.getExe pkgs.grimblast;
      in
        [
          # Screenshotting
          ",Print,exec,${grimblast} --notify --freeze copysave area"
          "SHIFT,Print,exec,${grimblast} --notify --freeze copy output"
        ]
        ++ (
          # Screen lock
          let
            swaylock = lib.getExe config.programs.swaylock.package;
          in
            lib.optionals config.programs.swaylock.enable [
              "SUPER, backspace, exec, ${swaylock} -S --grace 2 --grace-no-mouse"
            ]
        );
      # TODO : move app launcher keybinds here + add mako keybinds + keybinds for audio and brightness
    };
  };
}
