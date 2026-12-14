vim.loader.enable()

require "core/autocmds"
require "core/mappings"
require "core/options"
require "core/lsp"
require "core/diagnostic"

local path = vim.fn.expand "~/ghq/github.com/hachy/eva01.vim"
vim.opt.rtp:prepend(path)
vim.cmd.colorscheme "eva01-LCL"

require "plugin"
