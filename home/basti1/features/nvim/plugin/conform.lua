require('conform').setup({
  formatters_by_ft = {
    lua = {"stylua"},
    nix = {"alejandra"},
    rust = {"rustfmt"},
    tex = {"latexindent"};
  },

  format_on_save = {
    lsp_format = "fallback",
    timeout_ms = 500,
  },
})
