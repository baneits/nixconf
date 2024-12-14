{
  home.sessionVariables.EDITOR = "nvim";

  programs.neovim = {
    enable = true;
    
    extraConfig = 
      ''
        "Tabs
        set tabstop=2 "2 char-wide tab
        set expandtab "Use spaces
        set softtabstop=0 "Use same length as 'tabstop'
        set shiftwidth=0 "Use same length as 'tabstop'

	    "Line numbers
        set number relativenumber
      '';
  };
}
