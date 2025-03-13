local builtin = require("telescope.builtin")
--Search files
vim.keymap.set("n", "<leader>f", builtin.find_files, {})
-- Search files in current git repository
vim.keymap.set("n", "<C-P>", builtin.git_files, {})
-- search files containing specific word
vim.keymap.set("n", "<leader>s", function()
  builtin.grep_string({ search = vim.fn.input("Grep > ") });  
end)
