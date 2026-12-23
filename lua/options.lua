-- line numbering
vim.opt.cursorline = true
vim.opt.number = true
vim.opt.relativenumber = true

-- indentation
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4

-- shared clipboard with the operating system
vim.opt.clipboard = "unnamedplus"
-- WSL-only clipboard integration
-- if you don't need this, just delete it
if vim.fn.has("wsl") == 1 then
	vim.g.clipboard = {
		name = "WslClipboard",
		copy = {
			["+"] = "clip.exe",
			["*"] = "clip.exe",
		},
		paste = {
			["+"] = 'powershell.exe -NoLogo -NoProfile -Command [Console]::Out.Write($(Get-Clipboard -Raw).tostring().replace("`r", ""))',
			["*"] = 'powershell.exe -NoLogo -NoProfile -Command [Console]::Out.Write($(Get-Clipboard -Raw).tostring().replace("`r", ""))',
		},
		cache_enabled = 0,
	}
end

-- enable mouse mode
vim.opt.mouse = "a"

-- don't show the standart mode (statusline should show it)
vim.opt.showmode = false

-- enable undo/redo changes after reopening a file
vim.opt.undofile = true

-- searching
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.wrap = false
vim.opt.smartindent = true
vim.opt.inccommand = "split"
vim.opt.laststatus = 3

-- how new splits should be open
vim.opt.splitright = true
vim.opt.splitbelow = true

-- minimal number of screen lies to keep above and below the cursor
vim.opt.scrolloff = 5

-- hide command line
-- vim.o.cmdheight = 0

-- highlight when yanking
vim.api.nvim_create_autocmd("TextYankPost", {
	desc = "highlight when yanking",
	group = vim.api.nvim_create_augroup("highlight-yank", { clear = true }),
	callback = function() vim.hl.hl_op() end,
})

vim.diagnostic.config({
	float = {
		border = "rounded",
		source = "if_many",
	},
})
