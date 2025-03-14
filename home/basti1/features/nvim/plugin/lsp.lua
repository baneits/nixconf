local lspconfig = require("lspconfig")
local cmp_nvim_lsp = require("cmp_nvim_lsp")

 vim.api.nvim_create_autocmd("LspAttach", {
  --group = vim.api.nvim_create_autogroup("UserLspConfig", {}),
  callback = function(ev)

    local opts = {buffer = ev.buf, remap = false}
    -- shorten the keymap attribution
    local bufmap = function(keys, func)
      vim.keymap.set("n", keys, func, opts)
    end

    bufmap("gd", vim.lsp.buf.definition)
    bufmap("K", vim.lsp.buf.hover)
    bufmap("<leader>vws", vim.lsp.buf.workspace_symbol)
    -- bufmap("<leader>vd", vim.lsp.diagnostic.open_float)
    bufmap("(d", vim.diagnostic.goto_next) -- remove when after nvim 0.11
    bufmap(")d", vim.diagnostic.goto_prev) -- remove when after nvim 0.11

    -- bufmap("(d", vim.diagnostic.jump({count=1, float = true})) -- uncumment after nvim 0.11
    -- bufmap(")d", vim.diagnostic.jump({count=-1, float = true})) -- uncomment after nvim 0.11
    bufmap("<leader>vca", vim.lsp.buf.code_action)
    bufmap("<leader>vrr", vim.lsp.buf.references)
    bufmap("<leader>vrn", vim.lsp.buf.rename)
    vim.keymap.set("i", "<C-h>", vim.lsp.buf.signature_help, opts)
  end,
})


local capabilities = cmp_nvim_lsp.default_capabilities()

lspconfig.lua_ls.setup {
  capabilities = capabilities,
}

lspconfig.nixd.setup({
  capabilities = capabilities,
  cmd = {"nixd"},
  settings = {
    nixd = {
      nixpkgs = {
        expr = "import <nixpkgs> {}",
      },
      formatting = {
        command = {"alejandra"}, -- or nixfmt or nixpkgs-fmt
      },
    },
  },
})

lspconfig.pyright.setup {
  capabilities = capabilities,
}


