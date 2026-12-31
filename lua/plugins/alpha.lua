return {
	{
		"goolord/alpha-nvim",
		dependencies = { "nvim-tree/nvim-web-devicons" },
		lazy = false,
		priority = 1000,
		config = function()
			local alpha = require("alpha")
			local dashboard = require("alpha.themes.dashboard")

			dashboard.section.header.val = {
				[[      |\      _,,,---,,_]],
				[[ZZZzz /,`.-'`'    -.  ;-;;,_]],
				[[     |,4-  ) )-,_. ,\ (  `'-']],
				[[    '---''(_/--'  `-'\_)]],
			}
			dashboard.section.header.opts.hl = "Type"

			dashboard.section.buttons.val = {
				dashboard.button("h", "󰋚  Recents", "<cmd>Telescope oldfiles<cr>"),
				dashboard.button("b", "󰀿  Buffers", "<cmd>Telescope buffers<cr>"),
				dashboard.button("y", "  Explore", "<cmd>Oil<cr>"),
				dashboard.button("/", "󰊄  Ripgrep", "<cmd>Telescope live_grep<cr>"),
				dashboard.button("v", "󰙪  Options", "<cmd>options<cr>"),
				dashboard.button("p", "󰄑  Plugins", "<cmd>Lazy<cr>"),
			}
			dashboard.section.buttons.opts.spacing = 1
			alpha.layout_element.wide_button = function(button, conf, state)
				button.opts.width = math.max(12, math.floor(state.win_width * 0.5))
				return alpha.layout_element.button(button, conf, state)
			end
			alpha.keymaps_element.wide_button = alpha.keymaps_element.button
			for _, button in ipairs(dashboard.section.buttons.val) do
				button.type = "wide_button"
				button.opts.cursor = 0
				button.opts.hl_shortcut = "Special"
			end

			local function info()
				local weekdays = { "Sun", "Mon", "Tue", "Wed", "Thu", "Fri", "Sat" }
				local months = { "Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec" }
				local date = os.date("*t")
				local today = ("Today is %s %02d %s"):format(weekdays[date.wday], date.day, months[date.month])
				local plugins = ("%d plugins in total"):format(require("lazy").stats().count)
				return {
					("┌─   %-20s─┐"):format(today),
					("└─   %-20s─┘"):format(plugins),
				}
			end

			dashboard.section.footer.val = "-aliceremake.nvim-"
			dashboard.section.footer.opts.hl = "Delimiter"
			dashboard.config.layout = {
				{ type = "padding", val = 4 },
				dashboard.section.header,
				{ type = "padding", val = 4 },
				{ type = "text", val = info, opts = { position = "center", hl = "Delimiter" } },
				{ type = "padding", val = 4 },
				dashboard.section.buttons,
				{ type = "padding", val = 6 },
				dashboard.section.footer,
			}
			dashboard.opts.opts.noautocmd = true
			alpha.setup(dashboard.config)

			vim.api.nvim_create_autocmd("BufEnter", {
				group = vim.api.nvim_create_augroup("alpha-empty-buffer", { clear = true }),
				callback = function()
					local buf = vim.api.nvim_get_current_buf()
					if
						vim.api.nvim_buf_get_name(buf) == ""
						and vim.bo[buf].buftype == ""
						and vim.bo[buf].filetype ~= "alpha"
						and vim.api.nvim_buf_line_count(buf) == 1
						and vim.api.nvim_buf_get_lines(buf, 0, 1, false)[1] == ""
					then
						vim.schedule(function()
							if vim.api.nvim_get_current_buf() == buf then
								vim.cmd("Alpha")
							end
						end)
					end
				end,
			})
		end,
	},
}
