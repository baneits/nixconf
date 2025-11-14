{
  config,
  lib,
  pkgs,
  ...
}: {
  imports = [
    ./common

    ./features/nvim
    ./features/desktop/hyprland
    ./features/games

    ./features/xdg.nix
    ./features/yazi.nix
    ./features/zathura.nix
  ];

  home = {
    username = lib.mkDefault "basti1";
    homeDirectory = lib.mkDefault "/home/${config.home.username}";
  };

  # https://nixos.wiki/wiki/FAQ/When_do_I_update_stateVersion
  home.stateVersion = "23.11";

  # Add stuff
  home.packages = with pkgs; [
    thunderbird
    obsidian

    xdg-utils
    swww
    libreoffice
    vlc

    keepassxc

    blueberry # Bluetooth interface

    yt-dlp # For downloading musics
    easytag # GUI to edit musics metadata

    localsend
    alacritty

    android-studio # For Android lecture
  ];

  programs.brave.enable = true;
  programs.google-chrome.enable = true; # exclusively to play GBF (give it a try if you love to grind)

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

  programs.obs-studio = {
    enable = true;
    plugins = with pkgs.obs-studio-plugins; [
      wlrobs
      obs-backgroundremoval
      obs-pipewire-audio-capture
    ];
  };
}
