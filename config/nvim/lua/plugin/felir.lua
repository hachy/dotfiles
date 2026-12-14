local path = vim.fn.expand "~/ghq/github.com/hachy/felir.nvim"
vim.opt.rtp:prepend(path)

require("felir").setup {}

vim.keymap.set("n", "<Space>f", "<Plug>(felir)")
