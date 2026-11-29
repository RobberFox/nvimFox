return {
	-- See `:help lspconfig-all` - list of LSPs
	clangd = {
		cmd = {
			"clangd",
			"--background-index",
			"--clang-tidy",
			"--header-insertion=iwyu",
		},
		init_options = {
			fallbackFlags = {
				"-std=c23", -- confligts with C++
				"-fsanitize=address,undefined",
				"-Wall",
				"-Wextra",
				"-Wpedantic",
			},
		},
	},

	ts_ls = {},
	-- vtsls = {}, -- when tsserver doesn"t work
	cssls = {},
	html = {},
	texlab = {},
	pyright = {},

	lua_ls = {
		settings = {
			Lua = {
				runtime = { -- telling to LSP Lua"s version
					version = "LuaJIT",
				},
				diagnostics = {
					-- globals = { "awesome", "client" }, -- To avoid "Undefined Global" warning
					disable = { "missing-fields", "undefined-global", "lowercase-global" } ,
				},
				workspace = {
					checkThirdParty = false,
					library = { -- Makes server aware of Neovim runtime files, awesome libraries
						vim.env.VIMRUNTIME,
						"/usr/share/awesome/lib/",
					},
				},
				completion = {
					callSnippet = "Replace",
				},
			},
		},
	},
}
