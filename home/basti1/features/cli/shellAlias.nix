{
  home.shellAliases = {
    # git aliases
    gits = "git status";
    gitd = "git diff --word-diff";
    gitl = "git log --oneline --all";
    gitlg = "git log --oneline --graph --all";
    gitc = "git commit -m";

    # Upate nix config
    homeup = "home-manager switch --flake ~/nixconf/";
    sysup = "sudo nixos-rebuild switch --flake ~/nixconf/";

    ls = "eza";
    cat = "bat";

    # Go to working folder
    cdn = "cd ~/nixconf && yazi";
    cdu = "cd ~/Documents/USN/3.CyberCrime/3.PortfolioAsignment/";
  };
}
