vim.loader.enable()

require "core/autocmds"
require "core/mappings"
require "core/options"
require "core/lsp"
require "core/diagnostic"

vim.pack.add { vim.fn.expand "file://$HOME/ghq/github.com/hachy/eva01.vim" }
vim.cmd.colorscheme "eva01-LCL"

require "plugin"
