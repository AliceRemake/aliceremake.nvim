return {
	"alex35mil/pi.nvim",
	opts = {
		process = {
			cmd = { "node", vim.fn.expand("~/.pi/agent/bin/pi-launcher.js"), "--mode", "rpc" },
		},
	},
	config = function(_, opts)
		require("pi").setup(opts)
		require("pi.ui.chat.history")._render_tables = function() end
		vim.keymap.set({ "n", "v" }, "<leader>pp", "<Cmd>PiContinue layout=side<CR>", { desc = "Pi side" })
		vim.keymap.set({ "n", "v" }, "<leader>pf", "<Cmd>PiContinue layout=float<CR>", { desc = "Pi float" })
		vim.keymap.set({ "n", "v" }, "<leader>pl", "<Cmd>PiToggleLayout<CR>", { desc = "Pi toggle layout" })
		vim.keymap.set({ "n", "v" }, "<leader>pc", "<Cmd>PiContinue<CR>", { desc = "Pi continue last session" })
		vim.keymap.set({ "n", "v" }, "<leader>pr", "<Cmd>PiResume<CR>", { desc = "Pi resume past session" })
		vim.keymap.set({ "n", "v" }, "<leader>pm", "<Cmd>PiSendMention<CR>", { desc = "Pi mention file/selection" })
		vim.keymap.set({ "n", "v" }, "<leader>pa", "<Cmd>PiAttention<CR>", { desc = "Pi open next attention request" })

		local pi = require("pi")

		local function render_history(buf)
			if not buf or not vim.api.nvim_buf_is_valid(buf) then
				return
			end
			local wins = vim.fn.win_findbuf(buf)
			if #wins == 0 then
				return
			end
			local ok, render_markdown = pcall(require, "render-markdown")
			if ok then
				render_markdown.render({ buf = buf, win = wins })
			end
		end

		local Chat = require("pi.ui.chat")
		local on_agent_end = Chat.on_agent_end
		function Chat:on_agent_end(...)
			on_agent_end(self, ...)
			render_history(self._history and self._history._buf)
		end

		local function map_scroll(buf, lhs, dir, desc)
			vim.keymap.set({ "n", "i" }, lhs, function()
				pi.scroll_chat_history(dir, 15)
			end, { buffer = buf, desc = desc })
		end

		local group = vim.api.nvim_create_augroup("pi-panels", { clear = true })
		vim.api.nvim_create_autocmd("FileType", {
			group = group,
			pattern = { "pi-chat-history", "pi-chat-prompt", "pi-chat-attachments" },
			callback = function(event)
				map_scroll(event.buf, "<PageUp>", "up", "Pi scroll history up")
				map_scroll(event.buf, "<PageDown>", "down", "Pi scroll history down")
			end,
		})
	end,
}
