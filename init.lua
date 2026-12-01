require("vim._core.ui2").enable({})
vim.g.mapleader = " "
vim.g.maplocalleader = " "
require("options")
require("keymap")
require("plugins")
require("lsp")

vim.g.material_style = "palenight"
vim.cmd.colorscheme "material"
