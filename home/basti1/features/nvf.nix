{
  programs.nvf = {
    enable = true;  
    
    settings = {
      vim = {
        options = {
          tabstop = 2;
          shiftwidth = 0;
        };

        syntaxHighlighting = true;
        spellcheck.enable = true;
        telescope.enable = true;
        
        autopairs.nvim-autopairs.enable = true;
        autocomplete.nvim-cmp.enable = true;

        languages = {
          enableLSP = true;
          enableFormat = true;
          enableTreesitter = true;
          enableExtraDiagnostics = true;

          markdown.enable = true;
          nix.enable = true;
          python.enable = true;
        };

        treesitter.context.enable = true;
      };
    };
  };
}
