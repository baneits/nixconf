{
  config, 
  lib,
  pkgs,
  ... 
}: {
  imports = [
    ./common

    ./features/desktop/hyprland
    ./features/yazi.nix
  ];
  
  home = {
    username = "basti1";
    homeDirectory = lib.mkDefault "/home/{$config.home.username}";
  };
 
  # https://nixos.wiki/wiki/FAQ/When_do_I_update_stateVersion
  home.stateVersion = "23.11"; 

  # Add stuff
  programs.neovim.enable = true;
  programs.yazi.enable = true;
  programs.zsh = {
    enable = true;
    oh-my-zsh = { 
      enable = true;
      theme = "steeef";
    };
  };
  
  programs.git.enable = true;

  home.packages = with pkgs; [
    thunderbird
    neovide
    obsidian

    poppler
    zathura

    waybar
    dunst
    libnotify
    swww
    kitty
  ];

  services.udiskie.enable = true;

  # Home Manager is pretty good at managing dotfiles. The primary way to manage
  # plain files is through 'home.file'.
  home.file = {
    # # Building this configuration will create a copy of 'dotfiles/screenrc' in
    # # the Nix store. Activating the configuration will then make '~/.screenrc' a
    # # symlink to the Nix store copy.
    # ".screenrc".source = dotfiles/screenrc;
  };

  # Home Manager can also manage your environment variables through
  # 'home.sessionVariables'. These will be explicitly sourced when using a
  # shell provided by Home Manager. If you don't want to manage your shell
  # through Home Manager then you have to manually source 'hm-session-vars.sh'
  # located at either
  #
  #  ~/.nix-profile/etc/profile.d/hm-session-vars.sh
  #
  # or
  #
  #  ~/.local/state/nix/profiles/profile/etc/profile.d/hm-session-vars.sh
  #
  # or
  #
  #  /etc/profiles/per-user/basti1/etc/profile.d/hm-session-vars.sh
  #
  home.sessionVariables = {
     EDITOR = "nvim";
  };
  
  # Let Home Manager install and manage itself.
  programs.home-manager.enable = true;
 
}
