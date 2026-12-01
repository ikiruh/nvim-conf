vim.pack.add({
	{ src = "https://github.com/marko-cerovac/material.nvim" },
	{ src = "https://github.com/neovim/nvim-lspconfig" },
	{ src = "https://github.com/mason-org/mason.nvim" },
	{ src = "https://github.com/mason-org/mason-lspconfig.nvim" },
	{ src = "https://github.com/nvim-tree/nvim-web-devicons" },
	{ src = "https://github.com/nvim-lualine/lualine.nvim" },
	{ src = "https://github.com/ibhagwan/fzf-lua" },
	
})
require("material").setup({
})
require("mason").setup({})
require("mason-lspconfig").setup({
	ensure_installed = {
		"lua_ls",
		"bashls",
		"gopls",
		"pyright",
	},
})

require("lualine").setup({
	options = {
		theme = "material",
	},
})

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
