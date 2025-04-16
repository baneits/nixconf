-- [[ Basic Keymaps ]]

vim.g.mapleader = vim.keycode('<Space>') -- equivalent to vim.g.mapleader = ' '

-- Clear highlights on search when pressing <Esc> in normal mode
--  See `:help hlsearch`
vim.keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>')

-- Open file explorer
-- see `:help Explore`
vim.keymap.set("n", "<leader>cd", vim.cmd.Ex)

 -- Keep cursor in place while moving up/down page
vim.keymap.set("n", "<C-d>", "<C-d>zz")
vim.keymap.set("n", "<C-u>", "<C-u>zz")

------------------------
-- Clipboard interaction
------------------------
vim.keymap.set({'n', 'x', 'o'}, 'gy', '"+y', {desc = 'Copy to clipboard'})
vim.keymap.set({'n', 'x', 'o'}, 'gp', '"+p', {desc = 'Paste clipboard text'})

------------------------
-- Undotree
------------------------
vim.keymap.set('n', '<leader>u', vim.cmd.UndotreeToggle, {desc = 'Togle [U]ndotree'})

------------------------
-- Commands
------------------------
vim.api.nvim_create_user_command('ReloadConfig', 'source $MYVIMRC', {})

local group = vim.api.nvim_create_augroup('user_cmds', {clear = true})

vim.api.nvim_create_autocmd('TextYankPost', {
  desc = 'Highlight on yank',
  group = group,
  callback = function()
    vim.highlight.on_yank({higroup = 'Visual', timeout = 200})
  end,
})

-- Allow to type 'q' instead of ':q' to exit help and man pages
vim.api.nvim_create_autocmd('FileType', {
  pattern = {'help', 'man'},
  group = group,
  command = 'nnoremap <buffer> q <cmd>quit<cr>'
})
