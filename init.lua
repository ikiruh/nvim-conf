vim.g.mapleader = " "
vim.g.maplocalleader = " "
require("config")
require("keymap")
require("plugins")
require("lsp")

vim.g.material_style = "palenight"
vim.cmd.colorscheme "material"
