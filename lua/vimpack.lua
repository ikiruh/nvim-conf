vim.pack.add({
	{ src = "https://github.com/marko-cerovac/material.nvim" },
	{ src = "https://github.com/neovim/nvim-lspconfig" },
	{ src = "https://github.com/mason-org/mason.nvim" },
	{ src = "https://github.com/mason-org/mason-lspconfig.nvim" },
	{ src = "https://github.com/nvim-tree/nvim-web-devicons" },
	{ src = "https://github.com/nvim-lualine/lualine.nvim" },
	{ src = "https://github.com/ibhagwan/fzf-lua" },
	
})
require("plugins.material")
require("plugins.mason")
require("plugins.lualine")

-- local actions = require("fzf-lua.actions")
-- require("fzf-lua").setup({
-- 	winopts = { bakdrop = 85 },
-- 	keymap = {
-- 		builtin = {
-- 			["<C-f>"] = "preview-page-down",
-- 			["<C-b>"] = "preview-page-up",
-- 			["<C-p>"] = "toggle-preview",
-- 		},
-- 		fzf = {
--
