if vim.g.vscode then
	local keymap = vim.keymap.set
	local opts = { noremap = true, silent = true }

	keymap({ "n", "v" }, "<Space>g", function()
		require("flash").jump()
	end, opts)
	keymap("n", "<leader>=", "<cmd>lua require('vscode').action('workbench.action.nextEditor')<CR>")
	keymap("n", "<leader>-", "<cmd>lua require('vscode').action('workbench.action.previousEditor')<CR>")
	keymap("n", "<leader>1", "<cmd>lua require('vscode').action('workbench.action.openEditorAtIndex1')<CR>")
	keymap("n", "<leader>2", "<cmd>lua require('vscode').action('workbench.action.openEditorAtIndex2')<CR>")
	keymap("n", "<leader>3", "<cmd>lua require('vscode').action('workbench.action.openEditorAtIndex3')<CR>")
	keymap("n", "<leader>4", "<cmd>lua require('vscode').action('workbench.action.openEditorAtIndex4')<CR>")
	keymap("n", "<leader>5", "<cmd>lua require('vscode').action('workbench.action.openEditorAtIndex5')<CR>")
	keymap("n", "<leader>6", "<cmd>lua require('vscode').action('workbench.action.openEditorAtIndex6')<CR>")
	keymap("n", "<leader>7", "<cmd>lua require('vscode').action('workbench.action.openEditorAtIndex7')<CR>")
	keymap("n", "<leader>8", "<cmd>lua require('vscode').action('workbench.action.openEditorAtIndex8')<CR>")
	keymap("n", "<leader>9", "<cmd>lua require('vscode').action('workbench.action.openEditorAtIndex9')<CR>")
	keymap("n", "<leader>0", "<cmd>lua require('vscode').action('workbench.action.lastEditorInGroup')<CR>")
else
	local wk = require("which-key")
	local function go_to_buffer_safely(index)
		if vim.bo.filetype == "neo-tree" then
			if vim.fn.winnr("$") == 1 then
				vim.cmd("vsplit")
			else
				vim.cmd("wincmd l")
			end
		end
		require("bufferline").go_to_buffer(index, true)
	end

	wk.register({
		["<leader>"] = {
			name = "buffers&tabes",
			["n"] = { "<cmd>tabe<cr>", "new tab" },
			["]"] = { "<cmd>+tabnext<cr>", "next tab" },
			["["] = { "<cmd>-tabnext<cr>", "prev tab" },
			["="] = { "<cmd>BufferLineCycleNext<cr>", "next buffer" },
			["-"] = { "<cmd>BufferLineCyclePrev<cr>", "prev buffer" },
			["1"] = {
				function()
					go_to_buffer_safely(1)
				end,
				"go buffer 1",
			},
			["2"] = {
				function()
					go_to_buffer_safely(2)
				end,
				"go buffer 2",
			},
			["3"] = {
				function()
					go_to_buffer_safely(3)
				end,
				"go buffer 3",
			},
			["4"] = {
				function()
					go_to_buffer_safely(4)
				end,
				"go buffer 4",
			},
			["5"] = {
				function()
					go_to_buffer_safely(5)
				end,
				"go buffer 5",
			},
			["6"] = {
				function()
					go_to_buffer_safely(6)
				end,
				"go buffer 6",
			},
			["7"] = {
				function()
					go_to_buffer_safely(7)
				end,
				"go buffer 7",
			},
			["8"] = {
				function()
					go_to_buffer_safely(8)
				end,
				"go buffer 8",
			},
			["9"] = {
				function()
					go_to_buffer_safely(9)
				end,
				"go buffer 9",
			},
			["0"] = {
				function()
					go_to_buffer_safely(-1)
				end,
				"go last buffer",
			},
			["<Backspace>"] = {
				function()
					vim.cmd("BufferLinePickClose")
				end,
				"pick close buffer",
			},
			["<Space>"] = { "<cmd>BufferLinePick<cr>", "pick buffer" },
		},
		["<leader>f"] = {
			name = "Telescope",
			["g"] = { "<cmd>Telescope live_grep<cr>", "Telescope live grep" },
			["f"] = { "<cmd>Telescope find_files<cr>", "Telescope find file" },
			["b"] = { "<cmd>Telescope buffers<cr>", "Telescope find buffer" },
			["h"] = { "<cmd>Telescope help_tags<cr>", "Telescope find help tags" },
			["k"] = { "<cmd>Telescope keymaps<cr>", "Telescope find keymaps" },
			["r"] = { "<cmd>Telescope oldfiles<cr>", "Telescope find recent" },
		},
		["<leader>u"] = { "<cmd>UndotreeToggle<cr>", "open undo tree" },
		["<leader>m"] = { "<cmd>Outline<CR>", "Toggle syntax tree" },
		["<leader>v"] = {
			function()
				require("dropbar.api").pick()
			end,
			"dropbar pick",
		},
		["<leader>t"] = { "<cmd>Neotree reveal toggle<cr>", "Neotree" },
		["<leader>p"] = {
			function()
				require("conform").format({ lsp_fallback = true, async = false, timeout_ms = 1000 })
			end,
			"Format",
		},
		["<leader>g"] = {
			function()
				require("flash").jump()
			end,
			"Flash",
		},
		["<leader>s"] = {
			function()
				require("flash").treesitter()
			end,
			"Flash",
		},

		["g"] = {
			name = "lsp",
			["D"] = { vim.lsp.buf.declaration, "go to declaration" },
			["d"] = { vim.lsp.buf.definition, "go to definition" },
			["r"] = { vim.lsp.buf.references, "go to references" },
			["h"] = { vim.lsp.buf.hover, "hover" },
			["i"] = { vim.lsp.buf.implementation, "go to implementation" },
			["td"] = { vim.lsp.buf.type_definition, "go to type definition" },
			["e"] = { vim.diagnostic.open_float, "open diagnostic" },
			["p"] = { vim.diagnostic.goto_prev, "prev diagnostic" },
			["n"] = { vim.diagnostic.goto_next, "next diagnostic" },
		},
	}, { mode = "n" })

	wk.register({
		["<leader>g"] = {
			function()
				require("flash").jump()
			end,
			"Flash",
		},
		["<leader>p"] = {
			function()
				require("conform").format({ lsp_fallback = true, async = false, timeout_ms = 1000 })
			end,
			"Format",
		},
	}, { mode = "v" })
end
