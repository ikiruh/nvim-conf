vim.opt.cursorline = true

-- line numbering
vim.opt.number = true
vim.opt.relativenumber = true

-- indentation
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4

-- shared clipboard with the operating system
vim.opt.clipboard = "unnamedplus"

-- enable mouse mode
vim.opt.mouse = "a"

-- don't show the standart mode (statusline should show it)
vim.opt.showmode = false

-- enable undo/redo changes after reopening a file
vim.opt.undofile = true

-- searching
vim.opt.ignorecase = true
vim.opt.smartcase = true

-- how new splits should be open
vim.opt.splitright = true
vim.opt.splitbelow = true

-- minimal number of screen lies to keep above and below the cursor
vim.opt.scrolloff = 5

-- highlight yank text
local ag = vim.api.nvim_create_augroup
local highlight_group = ag("YanlHighLight", { clear = true })
vim.api.nvim_create_autocmd("TextYankPost", {
	pattern = "*",
	callback = function()
		vim.highlight.on_yank({ timeout = 170 })
	end,
	group = highlight_group,
})
