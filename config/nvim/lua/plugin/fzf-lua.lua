vim.pack.add { "https://github.com/ibhagwan/fzf-lua" }

vim.keymap.set("n", "<C-p>", "<Cmd>FzfLua files<CR>", { silent = true })
vim.keymap.set("n", "<Space>b", "<Cmd>FzfLua buffers<CR>", { silent = true })
vim.keymap.set("n", "<Space>G", "<Cmd>FzfLua live_grep<CR>", { silent = true })
vim.keymap.set("n", "<Space>h", "<Cmd>FzfLua history<CR>", { silent = true })
vim.keymap.set("n", "<Space>ml", "<Cmd>FzfLua files cwd='~/Dropbox/memo'<CR>", { silent = true })
