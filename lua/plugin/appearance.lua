return {
	{
		"folke/tokyonight.nvim",
		priority = 1000, -- Make sure to load this before all the other start plugins.
		init = function()
			vim.cmd.colorscheme "tokyonight-night"
			vim.cmd.hi "Comment gui=none"
		end,
	},

	{
		"echasnovski/mini.statusline",
		config = function()
			local statusline = require("mini.statusline")
			statusline.setup()
			statusline.section_location = function()
				return "%l:%L %-2v" -- formatting ruler as LINE:TOTAL COLUMN
			end
		end,
	},

	{
		"folke/todo-comments.nvim",
		event = "VimEnter",
		dependencies = { "nvim-lua/plenary.nvim" },
		opts = { signs = false }
	},

	{
		"folke/edgy.nvim",
		event = "VeryLazy",
		opts = {
			animate = {
				enabled = false,
			},
			left = {
				--{ ft = "leetcode.nvim", size = { width = 80 } },
				{ ft = "NvimTree", size = { width = 30 } },
				{ ft = "dapui_scopes", size = { width = 40 } },
				{ ft = "dapui_breakpoints", size = { width = 40 } },
				{ ft = "dapui_stacks", size = { width = 40 } },
				{ ft = "dapui_watches", size = { width = 40 } },
			},
			bottom = {
				{ ft = "dap-repl", size = { height = 12 } },
				{ ft = "dapui_console", size = { height = 12 } },
				{ ft = "trouble", size = { height = 10 } },
			},
		},
	}
}
