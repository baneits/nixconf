local lspconfig = require('lspconfig')
local cmp_nvim_lsp = require('cmp_nvim_lsp')

 vim.api.nvim_create_autocmd('LspAttach', {
  desc = 'LSP actions',
  --group = vim.api.nvim_create_autogroup('UserLspConfig', {}),
  callback = function(ev)

    local opts = {buffer = ev.buf, remap = false}
    -- shorten the keymap attribution
    local bufmap = function(mode, keys, func)
      vim.keymap.set(mode, keys, func, opts)
    end

    bufmap('n', 'gd', vim.lsp.buf.definition)
    bufmap('n', 'K', vim.lsp.buf.hover)
    bufmap('n', '<leader>vws', vim.lsp.buf.workspace_symbol)
    -- bufmap('n', '<leader>vd', vim.lsp.diagnostic.open_float)
    bufmap('n', '(d', vim.diagnostic.goto_next) -- remove when after nvim 0.11
    bufmap('n', ')d', vim.diagnostic.goto_prev) -- remove when after nvim 0.11
    -- bufmap('n', '(d', vim.diagnostic.jump({count=1, float = true})) -- uncumment after nvim 0.11
    -- bufmap('n', ')d', vim.diagnostic.jump({count=-1, float = true})) -- uncomment after nvim 0.11

    bufmap('n', '<leader>vca', vim.lsp.buf.code_action)
    bufmap('n', '<leader>vrr', vim.lsp.buf.references)
    bufmap('n', '<leader>vrn', vim.lsp.buf.rename)
    bufmap('i', '<C-h>', vim.lsp.buf.signature_help)
  end,
})


local capabilities = cmp_nvim_lsp.default_capabilities()

lspconfig.lua_ls.setup {
  capabilities = capabilities,
  settings = {
    Lua = {
      diagnostics = {
        globals = {'vim'}
      }
    },
  }
}

lspconfig.nixd.setup({
  capabilities = capabilities,
  cmd = {'nixd'},
  settings = {
    nixd = {
      nixpkgs = {
        expr = 'import <nixpkgs> {}',
      },
      formatting = {
        command = {'alejandra'}, -- or nixfmt or nixpkgs-fmt
      },
      options = {
        nixos = {
          -- Add nixpkgs options completion
          -- Rename 'nitro5' by your configuration name
          expr = '(builtins.getFlake ("git+file://" + toString ./.)).nixosConfigurations.nitro5.options',
        },
        home_manager = {
          -- By default there is no home-manager options completion
          -- Rename 'basti1@nitro5' by your own home configuration name
          expr = '(builtins.getFlake ("git+file://" + toString ./.)).homeConfigurations."basti1@nitro5".options',
        },
      },
    },
  },
})

lspconfig.pyright.setup {
  capabilities = capabilities,
}
