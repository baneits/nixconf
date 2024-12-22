{
  lib,
  pkgs,
  ...
}: {
  wayland.windowManager.hyprland.settings = {

    "$mainMod" = "SUPER";

    bindm = [
      "$mainMod ,mouse:272,movewindow"
      "$mainMod ,mouse:273,resizewindow"
    ];

    bind = let
      # Map keys to workspace numbers (AZERTY keyboard)
      workspaces = {
        "ampersand" = "1";
        "eacute" = "2";
        "quotedbl" = "3";
        "apostrophe" = "4";
        "parenleft" = "5";
        "minus" = "6";
        "egrave" = "7";
        "underscore" = "8";
        "ccedilla" = "9";
        "agrave" = "10";
      };
      # Map keys (arrows and hjkl) to hyprland directions (l, r, u, d)
      directions = rec {
        left = "l";
        right = "r";
        up = "u";
        down = "d";
        h = left;
        l = right;
        k = up;
        j = down;
      };
      grimblast = lib.getExe pkgs.grimblast;
    in
      [
        "$mainMod, Q, exec, kitty"
        "$mainMod, C, killactive"
        "$mainMod,M,exit"
	      "$mainMod SHIFT, F, togglefloating"
	      "$mainMod, P, pseudo" # dwindle
	      "$mainMod, J, togglesplit" # dwindle
	
	      # reload waybar
	      "$mainMod SHIFT, w, exec, waybar"

	      # Launch application with rofi
	      "$mainMod, S, exec, rofi -show drun -show-icons"
        
        # Screenshots
        ",Print,exec,${grimblast} --notify --freeze copysave area"
        "SHIFT,Print,exec,${grimblast} --notify --freeze copy output"

	      #"$mainMod ,f,fullscreen,1"

        #"$mainMod ,minus,splitratio,-0.25"
        #"$mainMod SHIFT,minus,splitratio,-0.3333333"

        #"$mainMod ,equal,splitratio,0.25"
        #"$mainMod SHIFT,equal,splitratio,0.3333333"

        #"$mainMod ,g,togglegroup"
        #"$mainMod ,t,lockactivegroup,toggle"
        #"$mainMod ,tab,changegroupactive,f"
        #"$mainMod SHIFT,tab,changegroupactive,b"

        #"$mainMod ,u,togglespecialworkspace"
        #"$mainMod SHIFT,u,movetoworkspacesilent,special"

	      "$mainMod, mouse_down, workspace, e+1"
	      "$mainMod, mouse_up, workspace, e-1"
      ]
      ++
      # Change workspace
      (lib.mapAttrsToList (key: n: "$mainMod ,${key},workspace,${n}") workspaces)
      ++
      # Move active window to workspace 
      (lib.mapAttrsToList (key: n: "$mainMod SHIFT,${key},movetoworkspacesilent,${n}") workspaces)
      ++
      # Move focus
      (lib.mapAttrsToList (key: direction: "$mainMod ,${key},movefocus,${direction}") directions)
      ++
      # Swap windows
      (lib.mapAttrsToList (key: direction: "$mainMod SHIFT,${key},swapwindow,${direction}") directions)
      ++
      # Move windows
      (lib.mapAttrsToList (
          key: direction: "$mainMod CONTROL,${key},movewindow,${direction}"
        )
        directions)
      ++
      # Move monitor focus
      (lib.mapAttrsToList (key: direction: "$mainMod ALT,${key},focusmonitor,${direction}") directions)
      ++
      # Move workspace to other monitor
      (lib.mapAttrsToList (
          key: direction: "$mainMod ALT SHIFT,${key},movecurrentworkspacetomonitor,${direction}"
        )
        directions);
      
      bindl = [
        # requires playerctl
        # "XF86AudioNext, exec, playerctl next"
        # "XF86AudioPause, exec, playerctl play-pause"
        # "XF86AudioPlay, exec, playerctl play-pause"
	      # "XF86AudioPrev, exec, playerctl previous"
      ];
      
      # Laptop multimedia keys for volume and LCD Brightness
      bindel = [
        # volume
        ",XF86AudioRaiseVolume, exec, wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%+" 
        ",XF86AudioLowerVolume, exec, wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"
        ",XF86AudioMute, exec, wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"
        # Brightness control (only works if the system has brightnessctl)
	      ",XF86MonBrightnessUp, exec, brightnessctl s 5%+"
        ",XF86MonBrightnessDown, exec, brightnessctl s 5%-" 
      ];
  };
}
