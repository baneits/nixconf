vim.g.mapleader = vim.keycode('<Space>')

vim.keymap.set("n", "<leader>e", vim.cmd.Ex, {desc = 'Open the explorer'})



------------------------
-- Clipboard interaction
------------------------
vim.keymap.set({'n', 'x', 'o'}, 'gy', '"+y', {desc = 'Copy to clipboard'})
vim.keymap.set({'n', 'x', 'o'}, 'gp', '"+p', {desc = 'Paste clipboard text'})
