vim.pack.add { vim.fn.expand "file://$HOME/ghq/github.com/hachy/felir.nvim" }

require("felir").setup {}

vim.keymap.set("n", "<Space>f", "<Plug>(felir)")
