return {
	{
		"nvim-treesitter/nvim-treesitter",
		branch = "main",
		lazy = false,
		build = ":TSUpdate",
		config = function()
			require("nvim-treesitter").install({
				"lua",
				"vim",
				"c",
				"cpp",
				"go",
				"python",
				"vimdoc",
				"rust",
				"toml",
				"json",
				"yaml",
				"markdown",
				"markdown_inline",
			})

			vim.api.nvim_create_autocmd("FileType", {
				callback = function()
					pcall(vim.treesitter.start)
					vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
				end,
			})
		end,
	},
	{
		"Bekaboo/dropbar.nvim",
		-- optional, but required for fuzzy finder support
		dependencies = { "nvim-telescope/telescope-fzf-native.nvim" },
		config = function()
			local dbopts = require("dropbar.configs").opts
			local utils = require("dropbar.utils")
			dbopts.menu.keymaps = {
				["j"] = "<C-w>q",
				["<Esc>"] = function()
					utils.menu.exec("close")
				end,
				["l"] = function()
					local menu = utils.menu.get_current()
					if not menu then
						return
					end
					local cursor = vim.api.nvim_win_get_cursor(menu.win)
					local component = menu.entries[cursor[1]]:first_clickable(cursor[2])
					if component then
						menu:click_on(component, nil, 1, "l")
					end
				end,
				["<CR>"] = function()
					local menu = utils.menu.get_current()
					if not menu then
						return
					end
					local cursor = vim.api.nvim_win_get_cursor(menu.win)
					local component = menu.entries[cursor[1]]:next_clickable(cursor[2])
					if component then
						menu:click_on(component, nil, 1, "l")
					end
				end,
				["i"] = {},
				["<LeftMouse>"] = function()
					local menu = utils.menu.get_current()
					if not menu then
						return
					end
					local mouse = vim.fn.getmousepos()
					local clicked_menu = utils.menu.get({
						win = mouse.winid,
					})
					-- If clicked on a menu, invoke the corresponding click action,
					-- else close all menus and set the cursor to the clicked window
					if clicked_menu then
						clicked_menu:click_at({ mouse.line, mouse.column - 1 }, nil, 1, "l")
						--[[ return ]]
					end
					utils.menu.exec("close")
					utils.bar.exec("update_current_context_hl")
					if vim.api.nvim_win_is_valid(mouse.winid) then
						vim.api.nvim_set_current_win(mouse.winid)
					end
				end,
				["<MouseMove>"] = function()
					local menu = utils.menu.get_current()
					if not menu then
						return
					end
					local mouse = vim.fn.getmousepos()
					utils.menu.update_hover_hl(mouse)
					if dbopts.menu.preview then
						utils.menu.update_preview(mouse)
					end
				end,
			}
			dbopts.menu.win_configs.border = "rounded"
			dbopts.bar.pick.pivots = "asdfjklghweruiovnmbty"
			dbopts.bar.enable = function(buf, win, _)
				buf = vim._resolve_bufnr(buf)
				if not vim.api.nvim_buf_is_valid(buf) or not vim.api.nvim_win_is_valid(win) then
					return false
				end
				if
					not vim.api.nvim_buf_is_valid(buf)
					or not vim.api.nvim_win_is_valid(win)
					or vim.fn.win_gettype(win) ~= ""
					or vim.wo[win].winbar ~= ""
					or vim.bo[buf].ft == "help"
					or vim.bo[buf].ft == "neo-tree"
					or vim.bo[buf].ft == "alpha"
				then
					return false
				end
				local stat = vim.uv.fs_stat(vim.api.nvim_buf_get_name(buf))
				if stat and stat.size > 1024 * 1024 then
					return false
				end
				return vim.bo[buf].ft == "markdown"
					or pcall(vim.treesitter.get_parser, buf)
					or not vim.tbl_isempty(vim.lsp.get_clients({
						bufnr = buf,
						method = "textDocument/documentSymbol",
					}))
			end
		end,
	},
	{
		"hedyhli/outline.nvim",
		lazy = true,
		cmd = { "Outline", "OutlineOpen" },
		opts = {
			keymaps = {
				show_help = "?",
				close = { "<Esc>", "q" },
				goto_location = "e",
				peek_location = "o",
				goto_and_close = "<CR>",
				restore_location = "H",
				hover_symbol = "h",
				toggle_preview = "<TAB>",
				rename_symbol = "r",
				code_actions = "a",
				fold = "j",
				fold_toggle = "t",
				fold_toggle_all = "T",
				unfold = "l",
				unfold_all = "W",
				fold_reset = "E",
				down_and_jump = "<C-k>",
				up_and_jump = "<C-i>",
			},
		},
	},
}
