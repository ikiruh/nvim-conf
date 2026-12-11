require("vim._core.ui2").enable({})
vim.g.mapleader = " "
vim.g.maplocalleader = " "
require("options")
require("vimpack")
require("lsp")
require("keymap")

-- vim.g.material_style = "palenight"
vim.cmd.colorscheme "catppuccin-nvim"
