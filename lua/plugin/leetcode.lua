return {
	"kawre/leetcode.nvim",
	build = ":TSUpdate html", -- if you have `nvim-treesitter` installed
	dependencies = {
		-- include a picker of your choice, see picker section for more details
		"nvim-lua/plenary.nvim",
		"MunifTanjim/nui.nvim",
	},
	opts = {
		lang = "c",

		storage = {
			home = vim.fn.expand("~/code/leetcode"),
			cache = vim.fn.stdpath("cache") .. "/leetcode",
		},
	},
}
