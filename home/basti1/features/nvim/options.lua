------------------------
-- Editor config
------------------------
-- Enable line numbers
vim.o.number = true

-- Disable line wrapping
vim.o.wrap = false


-- Adjust the width of the tab character
vim.o.tabstop = 2
vim.o.shiftwidth = 2

-- Ignore case when search pattern is all lowercase
vim.o.smartcase = true
vim.o.ignorecase = true

-- Clear search highlights after submit
vim.o.hlsearch = false

------------------------
-- Theme config
------------------------
vim.cmd[[colorscheme tokyonight]]

