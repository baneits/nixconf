vim.g.mapleader = vim.keycode('<Space>')

vim.keymap.set("n", "<leader>pv", vim.cmd.Ex, {desc = 'Open the explorer'})



------------------------
-- Clipboard interaction
------------------------
vim.keymap.set({'n', 'x', 'o'}, 'gy', '"+y', {desc = 'Copy to clipboard'})
vim.keymap.set({'n', 'x', 'o'}, 'gp', '"+p', {desc = 'Paste clipboard text'})

------------------------
-- Undotree
------------------------
vim.keymap.set('n', '<leader><F5>', vim.cmd.UndotreeToggle)
