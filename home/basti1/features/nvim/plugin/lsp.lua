vim.api.nvim_create_autocmd("LspAttach", {
	desc = "LSP actions",
	group = vim.api.nvim_create_augroup("lsp-attach", { clear = true }),
	callback = function(event)
		-- shorten the keymap attribution
		local bufmap = function(keys, func, desc, mode)
			mode = mode or "n"
			vim.keymap.set(mode, keys, func, { buffer = event.buf, desc = "LSP: " .. desc })
		end
		-- The idea behind the use of the leader key here is that if the keybind is used often then I will not put it behind the leader key

		-- Opens a popup that displays documentation about the word under your cursor
		-- See `:help K` for why this keymap
		bufmap("K", vim.lsp.buf.hover, "Hover Documentation")

		-- Rename the variable under your cursor.
		--  Most Language Servers support renaming across files, etc.
		bufmap("<leader>rn", vim.lsp.buf.rename, "[R]e[n]ame")

		-- Execute a code action, usually your cursor needs to be on top of an error
		-- or a suggestion from your LSP for this to activate.
		bufmap("<leader>vca", vim.lsp.buf.code_action, "[V]iew [C]ode [A]ction", { "n", "x" })

		-- Find references for the word under your cursor.
		bufmap("gr", require("telescope.builtin").lsp_references, "[G]oto [R]eferences")

		-- Jump to the implementation of the word under your cursor.
		--  Useful when your language has ways of declaring types without an actual implementation.
		bufmap("<leader>gi", require("telescope.builtin").lsp_implementations, "[G]oto [I]mplementation")

		-- Jump to the definition of the word under your cursor.
		--  This is where a variable was first declared, or where a function is defined, etc.
		--  To jump back, press <C-t>.
		bufmap("gd", require("telescope.builtin").lsp_definitions, "[G]oto [D]efinition")

		-- WARN: This is not Goto Definition, this is Goto Declaration.
		--  For example, in C this would take you to the header.
		bufmap("gD", vim.lsp.buf.declaration, "[G]oto [D]eclaration")

		-- Fuzzy find all the symbols in your current document.
		--  Symbols are things like variables, functions, types, etc.
		bufmap("<leader>ds", require("telescope.builtin").lsp_document_symbols, "Open [D]ocument [S]ymbols")

		-- Fuzzy find all the symbols in your current workspace.
		--  Similar to document symbols, except searches over your entire project.
		bufmap("gW", require("telescope.builtin").lsp_dynamic_workspace_symbols, "Open Workspace Symbols")

		-- Jump to the type of the word under your cursor.
		--  Useful when you're not sure what type a variable is and you want to see
		--  the definition of its *type*, not where it was *defined*.
		bufmap("gt", require("telescope.builtin").lsp_type_definitions, "[G]oto [T]ype Definition")
	end,
})

-- Configure Lua lsp and use lazydev to make luaLs aware of neovim namespace
require("lazydev").setup({})
vim.lsp.config("lua_ls", {
	-- Command and arguments to start the server
	cmd = { "lua-language-server" },
	-- Filetypes to automatically attach to
	filetypes = { "lua" },
	-- Sets the "workspace" to the directory where any of these files is found.
	-- Files that share a root directory will reuse the LSP server connection.
	-- Nested lists indicate equal priority, see |vim.lsp.Config|.
	root_markers = {
		".luarc.json",
		".luarc.jsonc",
		".luacheckerc",
		".stylua.toml",
		"stylua.toml",
		"selene.toml",
		"selene.yml",
		".git",
	},
})
vim.lsp.enable("lua_ls")

vim.lsp.config("nixd", {
	cmd = { "nixd" },
	filetypes = { "nix" },
	settings = {
		nixd = {
			nixpkgs = {
				expr = "import <nixpkgs> {}",
			},
			formatting = {
				command = { "alejandra" }, -- or nixfmt or nixpkgs-fmt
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
vim.lsp.enable("nixd")

vim.lsp.config("pyright", {
	cmd = { "pyright" },
	filetypes = { "py" },
})
vim.lsp.enable("pyright")

vim.lsp.config("rust_analyzer", {
	cmd = { "rust-analyser" },
	filetypes = { "rs" },
})
vim.lsp.enable("rust_analyser")
