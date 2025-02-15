{
  pkgs,
  ...
} : {

  imports = [
    ./cmus.nix
    ./zsh.nix
    ./fzf.nix
  ];
  
  home.packages = with pkgs; [
    neofetch
    
    bc # Calculator
    eza # Better ls
    fd # Better find
    ripgrep # Better grep
  ];
}
