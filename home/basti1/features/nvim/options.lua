------------------------
-- Editor config
------------------------
-- Enable line numbers
vim.o.number = true
vim.o.relativenumber = true

-- Disable line wrapping
vim.o.wrap = false


-- Adjust the width of the tab character
vim.o.tabstop = 2
vim.o.shiftwidth = 2
vim.o.expandtab = true

-- Ignore case when search pattern is all lowercase
vim.o.smartcase = true
vim.o.ignorecase = true

-- Clear search highlights after submit
vim.o.hlsearch = false

------------------------
-- Theme config
------------------------
require('tokyonight').setup({
	style = 'moon',
  transparent = true,
	on_highlights = function (hl, c)
		-- set telescope bg transparent
		hl.TelescopeNormal = {
			fg = c.fg_dark,
		}
		hl.TelescopeBorder = {
			fg = c.bg_dark,
		}
	end,
})

vim.cmd[[colorscheme tokyonight]]

