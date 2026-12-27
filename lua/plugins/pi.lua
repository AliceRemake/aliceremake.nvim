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
		vim.keymap.set({ "n", "v" }, "<leader>pp", function() vim.cmd("PiContinue layout=side") end, { desc = "Pi side" })
		vim.keymap.set({ "n", "v" }, "<leader>pf", function() vim.cmd("PiContinue layout=float") end, { desc = "Pi float" })
		vim.keymap.set({ "n", "v" }, "<leader>pl", "<Cmd>PiToggleLayout<CR>", { desc = "Pi toggle layout" })
		vim.keymap.set({ "n", "v" }, "<leader>pc", "<Cmd>PiContinue<CR>", { desc = "Pi continue last session" })
		vim.keymap.set({ "n", "v" }, "<leader>pr", "<Cmd>PiResume<CR>", { desc = "Pi resume past session" })
		vim.keymap.set({ "n", "v" }, "<leader>pm", "<Cmd>PiSendMention<CR>", { desc = "Pi mention file/selection" })
		vim.keymap.set({ "n", "v" }, "<leader>pa", "<Cmd>PiAttention<CR>", { desc = "Pi open next attention request" })

		local pi = require("pi")
		local group = vim.api.nvim_create_augroup("pi-panels", { clear = true })
		vim.api.nvim_create_autocmd("FileType", {
			group = group,
			pattern = { "pi-chat-history", "pi-chat-prompt", "pi-chat-attachments" },
			callback = function(event)
				local function map(mode, lhs, rhs, desc)
					vim.keymap.set(mode, lhs, rhs, { buffer = event.buf, desc = desc })
				end

				map({ "n", "i" }, "<PageUp>", function()
					pi.scroll_chat_history("up", 15)
				end, "Pi scroll history up")
				map({ "n", "i" }, "<PageDown>", function()
					pi.scroll_chat_history("down", 15)
				end, "Pi scroll history down")
			end,
		})
	end,
}
