vim.pack.add { "https://github.com/m4xshen/autoclose.nvim" }

require("autoclose").setup {
  keys = {
    ["`"] = { escape = false, close = true, pair = "``" },
  },
}
