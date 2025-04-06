{
  pkgs,
  ...
}:{
  home.sessionVariables.EDITOR = "nvim";

  programs.neovim = {
    
    enable = true;
    
    viAlias = true;
    vimAlias = true;

    extraPackages = with pkgs; [
      lua-language-server  
      nixd
      pyright
      rust-analyzer
    ];
    

    plugins = with pkgs.vimPlugins; [
      # Theme
      {
        plugin = tokyonight-nvim;
        #type = "lua";
        #config = "${builtins.readFile ./plugin/tokyonight.lua}";
      }
      {
        plugin = telescope-nvim;
        type = "lua";
        config = "${builtins.readFile ./plugin/telescope.lua}";
      }
      
      {
        plugin = nvim-lspconfig;
        type = "lua";
        config = "${builtins.readFile ./plugin/lsp.lua}";
      }
      
      # Autocompletion
      {
        plugin = nvim-cmp;
        type = "lua";
        config = "${builtins.readFile ./plugin/cmp.lua}";
      }
      cmp-nvim-lsp
      cmp-nvim-lua
      nvim-autopairs
      luasnip

      # For training purposes
      vim-be-good

      # QoL
      undotree
      
      # Treesitter code highlighting packages
      {
        plugin = (nvim-treesitter.withPlugins (p: [
          p.tree-sitter-nix
          p.tree-sitter-vim
          p.tree-sitter-bash
          p.tree-sitter-lua
          p.tree-sitter-python
          p.tree-sitter-rust
        ]));
        type = "lua";
        config = "${builtins.readFile ./plugin/treesitter.lua}";
      }
      playground # test treesitter

    ];
    #    extraConfig = ''
    #      "Tabs
    #      set tabstop=2 "2 char-wide tab
    #      set expandtab "Use spaces
    #      set softtabstop=0 "Use same length as 'tabstop'
    #      set shiftwidth=0 "Use same length as 'tabstop'
    #
    #      "Line numbers
    #      set number relativenumber
    #      '';

    extraLuaConfig = ''
    	${builtins.readFile ./options.lua}
    	${builtins.readFile ./remap.lua}
    '';
  };
}
