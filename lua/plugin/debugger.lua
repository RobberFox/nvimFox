return {
	{
		"mfussenegger/nvim-dap",
		dependencies = {
			-- Creates a beautiful debugger UI
			"rcarriga/nvim-dap-ui",
			-- Required dependency for nvim-dap-ui
			"nvim-neotest/nvim-nio",
			-- Optional: Shows variable values inline as virtual text
			"theHamsta/nvim-dap-virtual-text",
			-- Optional: Installs debug adapters automatically via Mason
			"jay-babu/mason-nvim-dap.nvim",
		},
		--lazy = true,
		--event = {
		--	"BufReadPre *.{c,cpp,h,hpp,rs,go,py,lua,js,ts}",
		--	"BufNewFile *.{c,cpp,h,hpp,rs,go,py,lua,js,ts}",
		--},

		keys = {
			{ "<leader>db", function() require("dap").toggle_breakpoint() end, desc = "Toggle Breakpoint" },
			{ "<leader>dB", function() require("dap").clear_breakpoints() end, desc = "Clear Breakpoints" },
			{ "<leader>dc", function() require("dap").continue() end, desc = "Start / Continue" },
			{ "<A-i>", function() require("dap").step_into() end, mode = { "n", "i" }, desc = "Step Into" },
			{ "<A-y>", function() require("dap").run_to_cursor() end, mode = { "n", "i" }, desc = "Run to Cursor" },
			-- { "<leader>du", function() require("dap").step_back() end, desc = "Step Back" },
			{ "<A-o>", function() require("dap").step_over() end, mode = { "n", "i" }, desc = "Step Over" },
			{ "<A-p>", function() require("dap").step_out() end, mode = { "n", "i" }, desc = "Step Out" },
			{ "<leader>dt", function() require("dap").terminate() end, desc = "Terminate" },
			{ "<leader>dq", function() require("dapui").toggle() end, desc = "Toggle DAP UI" },
			{ "<leader>dq", function() require("dapui").toggle() end, desc = "Toggle DAP UI" },
			{ "<leader>dk", function() require("dap").up() end, desc = "Stack Frame Up" },
			{ "<leader>dj", function() require("dap").down() end, desc = "Stack Frame Down" },
		},

		opts = function()
			local dap = require("dap")
			dap.adapters.gdb = {
				type = "executable",
				command = "gdb",
				args = {"--quiet", "--interpreter=dap", "--eval-command", "set print pretty on" },
			}
			dap.adapters.codelldb = {
				type = "server",
				port = "${port}",
				executable = {
					command = vim.fn.stdpath("data") .. "/mason/bin/codelldb",
					args = { "--port", "${port}" },
				},
			}

			dap.configurations.c = {
				{
					name = "Launch (gdb)",
					type = "codelldb",
					request = "launch",
					program = function()
						return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/", "file")
					end,
					cwd = "${workspaceFolder}",
					console = "externalTerminal",
					stopAtBeginningOfMainSubprogram = false,
					env = {
						ASAN_OPTIONS = "abort_on_error=1:detect_leaks=0",
						UBSAN_OPTIONS = "abort_on_error=1",
					},
				},
			}

			--dap.defaults.fallback.switchbuf = "usevisible,usetab,uselast"
			dap.defaults.codelldb.switchbuf = "usevisible,usetab,uselast"

			dap.defaults.fallback.force_external_terminal = true
			dap.defaults.fallback.external_terminal = {
				command = "/home/robert/.local/kitty.app/bin/kitty",
				args = {
					"@",
					"launch",
					"--type=tab",
					"--tab-title=nvim-dap",
				}
			}
		end,

		config = function()
			local dap = require("dap")
			local dapui = require("dapui")

			dapui.setup()
			require("nvim-dap-virtual-text").setup()

			-- Automatically open and close the UI when a debug session starts/ends
			dap.listeners.before.attach.dapui_config = function() dapui.open() end
			dap.listeners.before.launch.dapui_config = function() dapui.open() end
			dap.listeners.before.event_terminated.dapui_config = function() dapui.close() end
			dap.listeners.before.event_exited.dapui_config = function() dapui.close() end

			local function gdb_cmd(cmd)
				local session = dap.session()
				if not session then
					vim.notify("No active DAP session", vim.log.levels.WARN)
					return
				end
				session:evaluate(cmd, function(err)
					if err then
						vim.notify("GDB error: " .. tostring(err), vim.log.levels.ERROR)
					else
						vim.notify("Executed: " .. cmd, vim.log.levels.INFO)
					end
				end)
			end

			local map = require("langmapper").map
			map("n", "<leader>dr", function()
				gdb_cmd("record")
			end, { desc = "DAP: Start GDB recording" })

			map("n", "<leader>dR", function()
				gdb_cmd("record stop")
			end, { desc = "DAP: Stop GDB recording" })
			map("n", "<A-u>", function()
				gdb_cmd("reverse-next")
			end, { desc = "DAP: Reverse step over" })

		end,
	},
}
