return {
	{
		"obsidian-nvim/obsidian.nvim",
		version = "*",  -- recommended, use latest release instead of latest commit
		lazy = true,
		event = {
			"BufReadPre "..vim.fs.normalize("~/stellardriven") .. "/**.md",
			"BufNewFile "..vim.fs.normalize("~/stellardriven") .. "/**.md",
		},

		dependencies = {
			"saghen/blink.cmp",
		},

		config = function()
			require("custom.obsidian_config")
			local obsidian = require("obsidian")

			-- NOTE: Monkey patch
			local picker_util = require("obsidian.picker.util")
			picker_util.build_prompt = function()
				return ""
			end
			-- NOTE: Or just modify the function's output instead of overriding the whole thing:


			local function delete_to_trash()
				local note = obsidian.api.current_note()
				if not note or not note.path then
					return
				end
				local note_path = tostring(note.path) -- from path object to string
				local dest_path_obj = Obsidian.workspace.root / ".trash"

				if not dest_path_obj:is_dir() then
					dest_path_obj:mk_dir()
				end

				local out = vim.system({ "mv", note_path, tostring(dest_path_obj) }):wait() -- make this a sync operation

				if out.code ~= 0 then
					vim.notify("FAILED to delete to .trash")
				else
					vim.notify("File deleted to .trash")
				end
			end

			local map = require("langmapper").map

			map({"n", "i"}, "<C-S-d>", function()
				local current_buffer = vim.api.nvim_get_current_buf()
				delete_to_trash()
				vim.api.nvim_buf_delete(current_buffer, { force = true })
			end)


			-- NOTE: Automatic buffer-note syncing
			local function open_in_obsidian(uri_action)

				local api_key = os.getenv("OBSIDIAN_REST_API_KEY")
				if not api_key or api_key == "" then
					vim.notify("OBSIDIAN_REST_API_KEY is not set", vim.log.levels.ERROR)
					return
				end

				-- localhost:Port 27123 (REST API plugin's HTTP port)
				local url = "http://127.0.0.1:27123/" .. uri_action
				local cmd = {
					"curl", "-s", "-X", "POST",
					"-H", "Authorization: Bearer " .. api_key,
					url,
				}

				vim.system(cmd, {}, function(obj)
					if obj.code ~= 0 then
						vim.schedule(function()
							vim.notify("Failed to reach Obsidian Local REST API", vim.log.levels.ERROR)
						end)
					end
				end)
			end

			vim.api.nvim_create_autocmd({"BufEnter"}, {
				pattern = vim.fs.normalize("~/stellardriven") .. "/**.md",
				callback = function(ev)
					local bufnr = ev.buf

					local path = require("obsidian.note").from_buffer(bufnr).path:vault_relative_path()
					if not path then
						vim.notify("Not inside an Obsidian vault", vim.log.levels.WARN)
						return
					end

					-- URL-encode spaces and special characters (preserving forward slashes)
					local encoded_path = (path:gsub("([^%w%-_%.~/])", function(c)
						return string.format("%%%02X", string.byte(c))
					end))

					open_in_obsidian("open/"..encoded_path)
				end,
			})

			commands = {
				line_down = "commands/quickadd:choice:3927c283-4bfb-4424-bed8-f8131f290b8b",
				line_up = "commands/quickadd:choice:454052a1-c126-4fba-b374-043a7d59236f",
				half_down = "commands/quickadd:choice:d9798c96-7b2d-4862-962d-a5913cf07347",
				half_up = "commands/quickadd:choice:be90be56-fa68-4aad-bd71-cd8100cff217",
				bottom = "commands/quickadd:choice:e2e7508c-ca55-4280-a5a4-ce2e097a6883",
				top = "commands/quickadd:choice:4ab7ebce-8557-4832-9dd3-bf45293f002a",
			}

			vim.api.nvim_create_autocmd("FileType", {
				pattern = "markdown",
				callback = function(ev)
					local bufnr = ev.buf

					--map("n", "j", function() open_in_obsidian(commands.line_down)  return "j" end, { expr = true, buffer = bufnr })
					--map("n", "k", function() open_in_obsidian(commands.line_up)  return "k" end, { expr = true, buffer = bufnr })
					--map("n", "<C-e>", function() open_in_obsidian(commands.line_down)  return "<C-e>" end, { expr = true, buffer = bufnr })
					--map("n", "<C-y>", function() open_in_obsidian(commands.line_up)  return "<C-y>" end, { expr = true, buffer = bufnr })

					map("n", "<C-d>", function() open_in_obsidian(commands.half_down)  return "<C-d>" end, { expr = true, buffer = bufnr })
					map("n", "<C-u>", function() open_in_obsidian(commands.half_up)  return "<C-u>" end, { expr = true, buffer = bufnr })

					map("n", "G", function() open_in_obsidian(commands.bottom)  return "G" end, { expr = true, buffer = bufnr })
					map("n", "gg", function() open_in_obsidian(commands.top)  return "gg" end, { expr = true, buffer = bufnr })
				end
			})
		end
	},
}
