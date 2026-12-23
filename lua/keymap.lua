vim.keymap.set({ "n", "v" }, "<leader>d", [["_d]], { desc = "Delete without yanking" })
vim.keymap.set("n", "<C-c>", function ()
	local ns = vim.api.nvim_create_namespace("nvim.multicursor")
	if #vim.api.nvim_buf_get_extmarks(0, ns, 0, -1, { limit = 1 }) > 0 then
		vim.api.nvim_buf_clear_namespace(0, ns, 0, -1)
	else
		vim.cmd("nohls")
	end
end, { desc = "Clear highlight" })

vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv", { desc = "Moves lines down" })
vim.keymap.set("v", "K", ":m '>-2<CR>gv=gv", { desc = "Moves lines up" })

vim.keymap.set("v", "<", "<gv", { desc = "Unindent and keep selection" })
vim.keymap.set("v", ">", ">gv", { desc = "Indent and keep selection" })

vim.keymap.set({ "n", "v" }, "<leader>w", ":w<CR>", { desc = "Save file" })
vim.keymap.set({ "n", "v" }, "<leader>q", ":q<CR>", { desc = "Exit nvim" })
vim.keymap.set("n", "<leader>Q", ":q!<CR>", { desc = "Forcefully exit nvim" })

vim.keymap.set("t", "<Esc><Esc>", "<C-\\><C-n>", { desc = "Exit terminal mode" })
vim.keymap.set({ "n", "v" }, "<leader>t", function()
	vim.cmd.tabnew()
	vim.cmd.terminal()
	vim.cmd.startinsert()
end, { desc = "Open terminal in new tab" })

vim.keymap.set("n", "<C-h>", "<C-w><C-h>", { desc = "Move focus to the left window" })
vim.keymap.set("n", "<C-l>", "<C-w><C-l>", { desc = "Move focus to the right window" })
vim.keymap.set("n", "<C-j>", "<C-w><C-j>", { desc = "Move focus to the lower window" })
vim.keymap.set("n", "<C-k>", "<C-w><C-k>", { desc = "Move focus to the upper window" })

-- lsp
vim.keymap.set("n", "gd", vim.lsp.buf.definition, { desc = "Go to definition" })
vim.keymap.set("n", "gr", vim.lsp.buf.references, { desc = "Go to references" })
vim.keymap.set("n", "gi", vim.lsp.buf.implementation, { desc = "Go to implementation" })
vim.keymap.set("n", "gt", vim.lsp.buf.type_definition, { desc = "Go to type definition" })

vim.keymap.set("n", "K", function ()
	vim.lsp.buf.hover({
		border = "rounded",
		max_width = 80
	})
end , { desc = "Hover documentation" })
vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, { desc = "Rename symbol" })
vim.keymap.set({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, { desc = "Code action" })
vim.keymap.set("n", "<leader>cf", function()
	vim.lsp.buf.format({ async = true })
end, { desc = "Format buffer" })

vim.keymap.set("n", "<leader>cd", function ()
	vim.diagnostic.open_float({
		border = "rounded",
		scope = "line",
		winblend = 0,
	})
end, { desc = "Line diagnostic" })
vim.keymap.set("n", "[d", function() vim.diagnostic.jump({ count = -1, float = true }) end, { desc = "Prev diagnostic" })
vim.keymap.set("n", "]d", function() vim.diagnostic.jump({ count = 1, float = true }) end, { desc = "Next diagnostic" })

-- fzf
local fzf = require("fzf-lua")
vim.keymap.set("n", "<leader>ff", fzf.files, { desc = "fzf find files" })
vim.keymap.set("n", "<leader>fg", fzf.live_grep, { desc = "fzf grep" })
vim.keymap.set("n", "<leader>fw", fzf.grep_cword, { desc = "fzf grep under cursor" })

-- oil
vim.keymap.set("n", "-", ":Oil --float<CR>", { desc = "Open oil" })

-- which-key
vim.keymap.set("n", "<leader>?", function()
	require("which-key").show({ global = false })
end, { desc = "Buffer local keymaps" })
