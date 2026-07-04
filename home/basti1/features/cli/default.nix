{pkgs, ...}: {
  imports = [
    ./btop.nix
    ./cmus.nix
    ./fzf.nix
    ./git.nix
    ./shellAlias.nix
    ./zsh.nix
  ];

  home.packages = with pkgs; [
    fastfetch

    bc # Calculator
    eza # Better ls
    fd # Better find
    ripgrep # Better grep
    bat # Better cat
  ];
}
