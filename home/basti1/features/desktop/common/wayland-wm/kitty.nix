{pkgs, ...}: {
  programs.kitty = {
    enable = true;

    font = {
      name = "FiraCode Nerd Font Mono";
      # The package of the font should be installed in the font.nix file
      size = 15;
    };

    settings = {
      # Window layouts
      enabled_layouts = "Tall";
      background_opacity = 0.75;
    };
    
    keybindings = {
      # Move to the right window
      "alt+right" = "next_window";
      "alt+left" = "previous_window";
    };
  };
}
