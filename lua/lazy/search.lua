return {
	{
		"nvim-telescope/telescope.nvim",
		version = "*",
		dependencies = "nvim-lua/plenary.nvim",
		config = function()
			local opts = {
				theme = "dropdown",
				layout_config = {
					height = function(_, _, max_lines)
						return math.min(max_lines, 20)
					end,
				},
			}
			require("telescope").setup({
				defaults = {
					mappings = {
						i = {
							["<C-h>"] = "select_horizontal",
							["<C-v>"] = "select_vertical",
						},
						n = {
							["k"] = "move_selection_next",
							["i"] = "move_selection_previous",
							["<C-h>"] = "select_horizontal",
							["<C-v>"] = "select_vertical",
							["j"] = false,
						},
					},
				},
				pickers = {
					live_grep = opts,
					buffers = opts,
					find_files = opts,
					help_tags = opts,
					keymaps = opts,
					oldfiles = opts,
				},
				extensions = {
					-- Your extension configuration goes here:
					-- extension_name = {
					--   extension_config_key = value,
					-- }
					-- please take a look at the readme of the extension you want to configure
				},
			})
		end,
	},
}
