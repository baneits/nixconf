{pkgs, ...}: {
  home.sessionVariables.EDITOR = "nvim";

  programs.neovim = {
    enable = true;

    viAlias = true;
    vimAlias = true;

    extraPackages = with pkgs; [
      # Install lsp here
      lua-language-server
      nixd
      pyright
      rust-analyzer
      texlab

      # Install code formater here
      stylua # Lua code formater
      alejandra
      texlivePackages.latexindent
    ];

    plugins = with pkgs.vimPlugins; [
      # ==================================
      # Treesitter
      # ==================================
      {
        plugin = nvim-treesitter.withPlugins (p: [
          # Install tresitter grammar here
          p.tree-sitter-nix
          p.tree-sitter-vim
          p.tree-sitter-bash
          p.tree-sitter-lua
          p.tree-sitter-python
          p.tree-sitter-rust
          p.tree-sitter-latex
        ]);
        type = "lua";
        config = "${builtins.readFile ./plugin/treesitter.lua}";
      }
      playground # test treesitter

      # ==================================
      # The basics (feel free to disagree)
      # ==================================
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
      lazydev-nvim # To add neovim namespace to lsp

      # ==================================
      # Apearance
      # ==================================
      {
        plugin = tokyonight-nvim;
        type = "lua";
        config = "${builtins.readFile ./plugin/tokyonight.lua}";
      }
      {
        plugin = lualine-nvim;
        type = "lua";
        config = "${builtins.readFile ./plugin/lualine.lua}";
      }
      nvim-web-devicons

      # ==================================
      # Autocompletion
      # ==================================
      {
        # Autocompletion (TODO: Try blink.cmp)
        plugin = nvim-cmp;
        type = "lua";
        config = "${builtins.readFile ./plugin/cmp.lua}";
      }
      cmp-nvim-lsp
      cmp-nvim-lua
      nvim-autopairs
      # Luasnip and integration into neovim + snippets
      luasnip
      cmp_luasnip
      friendly-snippets

      # ==================================
      # QoL
      # ==================================
      undotree
      vim-sleuth
      which-key-nvim
      {
        plugin = conform-nvim;
        type = "lua";
        config = "${builtins.readFile ./plugin/conform.lua}";
      }
      # harpoon2 # This seems to be the more recent version

      # For training purposes
      vim-be-good
    ];

    extraLuaConfig = ''
      ${builtins.readFile ./settings.lua}
      ${builtins.readFile ./remap.lua}
    '';
  };
}
