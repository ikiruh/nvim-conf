require("oil").setup({
	default_file_explorer = true,
	columns = {
		"icon",
		"size",
		"mtime",
	},
	watch_for_changes = true,
	view_options = {
		show_hidden = true,
	},
	float = {
		padding = 2,
		max_width = 0.55,
		max_height = 0.8,
		border = "rounded",
	},
})
