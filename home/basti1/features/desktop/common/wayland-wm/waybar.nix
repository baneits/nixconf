{
  pkgs,
  lib,
  ...
}: {
  programs.waybar = {
    enable = true;
    settings = {
      mainbar = {
        # Settings for the position of the bar
        layer = "top";
        position = "top";

        # Settings for the spacing
        spacing = 2; # Gaps between modules (4px)
        margin-left = 10;
        margin-right = 10;
        margin-top = 7;
        margin-bottom = 0;

        exclusive = true;
        passthrough = false;
        gtk-layer-shell = true;

        modules-left = [
          "hyprland/workspaces"
          "mpris"
        ];
        modules-center = [
          "clock"
        ];
        modules-right = [
          "idle_inhibitor"
          "cpu"
          "memory"
          "pulseaudio"
          "backlight"
          "network"
          "bluetooth"
          "battery"
          "tray"
        ];

        # Individual modules

        cpu = {
          format = " {usage}%";
          tooltip = true;
          on-click = "kitty btop &"; # requires btop
        };
        memory = {
          format = " {}%";
          tooltip = true;
          # on-click = "";
        };
        battery = {
          states = {
            warning = 30;
            critical = 20;
          };
          format-icons = ["󰁺" "󰁻" "󰁼" "󰁽" "󰁾" "󰁿" "󰂀" "󰂁" "󰂂" "󰁹"];
          format = "{icon} {capacity}%";
          format-charging = "󰂄 {capacity}%";
        };
        mpris = {
          interval = 10;
          format = "{player_icon}";
          format-paused = "{status_icon} <i>{dynamic}</i>";
          on-click-middle = "playerctl play-pause";
          on-click = "playerctl previous";
          on-click-right = "playerctl next";
          scroll-step = 5.0;
          on-scroll-up = "wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-";
          on-scroll-down = "wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%+";
          smooth-scrolling-threshold = 1;
          player-icons = {
            chromium = "";
            default = "";
            firefox = "";
            kdeconnect = "";
            mopidy = "";
            mpv = "󰐹";
            spotify = "";
            vlc = "󰕼";
          };
          status-icons = {
            paused = "󰐎";
            playing = "";
            stopped = "";
          };
          # ignored-players = ["firefox"];
          max-length = 30;
        };

        "hyprland/workspaces" = {
          all-outputs = true;
          format = "{name}";
          format-icons = {
            default = "";
            active = "";
          };
          on-click = "activate";
          on-scroll-up = "hyprctl dispatch workspace e+1";
          on-scroll-down = "hyprctl dispatch workspace e-1";
        };

        idle_inhibitor = {
          format = "{icon} ";
          format-icons = {
            activated = "";
            deactivated = "";
          };
        };
        pulseaudio = {
          format = "{icon} {volume}%";
          format-muted = "󰸈 0%";
          format-bluetooth = "{icon} {volume}%  {format_source}";
          format-bluetooth-muted = " {icon} {format_source}";
          format-source = " {volume}%";
          format-source-muted = "";
          format-icons = {
            headphone = "";
            default = ["󰕿" "󰖀" "󰕾"];
          };
          on-click = lib.getExe pkgs.pavucontrol;
        };
        "pulseaudio#microphone" = {
          format = "{format_source}";
          format-source = " {volume}%";
          format-source-muted = "";
          on-click = "wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle";
          on-click-right = "${lib.getExe pkgs.pavucontrol}-t 4";
          on-scroll-up = "wpctl set-volume @DEFAULT_AUDIO_SOURCE@ 5%-";
          on-scroll-down = "wpctl set-volume @DEFAULT_AUDIO_SOURCE@ 5%+";
          tooltip-format = "{source_desc} | {source_volume}%";
          scroll-step = 5;
        };
        backlight = {
          interval = 2;
          align = 0;
          rotate = 0;
          format = "{icon} {percent}%";
          format-icons = ["" "" "" "" "" "" "" "" "" "" "" "" "" "" ""];
          tooltip-format = "backlight {percent}%";
          icon-size = 10;
          on-scroll-up = "brightnessctl s +5%";
          on-scroll-down = "brightnessctl s 5%-";
          smooth-scrolling-threshold = 1;
        };
        network = {
          format = "{ifname}";
          format-wifi = "{icon} ";
          format-ethernet = "󰌘";
          format-disconnected = "󰌙";
          format-linked = "󰈁 {ifname} (No IP)";
          tooltip-format-wifi = "{essid} {icon} {signalStrength}%";
          tooltip-format-ethernet = "{ifname} 󰌘";
          tooltip-format-disconnected = "󰌙 Disconnected";
          max-length = 30;
          format-icons = ["󰤯" "󰤟" "󰤢" "󰤥" "󰤨"];
          on-click-right = "kitty nmtui &";
        };
        bluetooth = {
          format = "";
          format-disabled = "󰂳";
          format-connected = "󰂱 {num_connections}";
          tooltip-format = " {device_alias}";
          tooltip-format-connected = "{device_enumerate}";
          tooltip-format-enumerate-connected = " {device_alias} 󰂄{device_battery_percentage}%";
          tooltip = true;
          on-click = "blueberry"; # requires blueberry
        };
        tray = {
          icon-size = 20;
          spacing = 4;
        };
        clock = {
          interval = 1;
          tooltip = true;
          format = "{:%H:%M}";
          tooltip-format = ''<tt><small>{calendar}</small></tt>'';
          calendar = {
            mode = "month";
            "mode-mon-col" = 3;
            "weeks-pos" = "right";
            "on-scroll" = 1;
            format = {
              months = "<span color='#ffead3'><b><big>{}</big></b></span>";
              weeks = "<span color='#99ffdd'><b>W{}</b></span>";
              weekdays = "<span color='#ffcc66'><b>{}</b></span>";
              today = "<span color='#ff6699'><b>{}</b></span>";
            };
          };
        };
      };
    };

    style = ''
          @define-color maroon #eba0ac;
          @define-color teal #94e2d5;
          @define-color brown #561508;

          * {
              font-family: FiraCode Nerd Font;
              font-size: 15px;
              font-weight: bold;
          }

          window#waybar {
              background: transparent;
              color: @teal;
              border-radius: 7rem;
              border-width: 2px;
              border-style: solid;
              border-color: @teal;
          }
          window#waybar.empty #window {
              background-color: transparent;
              padding: 0px;
              border: 0px;
          }

      /* -----------------------------------------------------
       * Workspaces
       * ----------------------------------------------------- */

          #workspaces {
              border-radius: 7rem;
              background-color: transparent;
          }

          #workspaces button {
              color: @teal;
              border-radius: 7rem;
          }

          #workspaces button.active {
              color: @brown;
              background-color: @teal;
              border-radius: 7rem;
          }

          #workspaces button:hover {
              color: @brown;
              background: none;
              border-radius: 7rem;
          }


      /* -----------------------------------------------------
       * Modules
       * ----------------------------------------------------- */
            #cpu,
            #memory,
            #battery,
            #power-profiles-daemon,
            #idle_inhibitor,
            #pulseaudio,
            #backlight,
            #network,
            #bluetooth,
            #tray,
            #clock,
            #mpd {
            	background-color: transparent;
                padding: 0 10px;
                border-radius: 7rem;
                /*border-width: 2px;
                border-style: solid;
                border-color: @teal;*/
            }

            #cpu:hover,
            #memory:hover,
            #battery:hover,
            #power-profiles-daemon:hover,
            #idle_inhibitor:hover,
            #pulseaudio:hover,
            #backlight:hover,
            #network:hover,
            #bluetooth:hover,
            #tray:hover,
            #clock:hover,
            #mpd:hover {
                background-color: @maroon;
                color: @brown;
            }

            #mpris {
            	border-radius: 7rem;
            	background-color: transparent;
            	padding: 0 10px;
            	/*border-width: 2px;
            	border-style: solid;
            	border-color: @teal;*/
            }
            #mpris:hover {
                background-color: @maroon;
                color: @brown;
            }


    '';
  };
}
