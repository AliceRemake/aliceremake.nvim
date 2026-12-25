return {
	"alex35mil/pi.nvim",
	opts = {
		process = {
			cmd = { "node", vim.fn.expand("~/.pi/agent/bin/pi-launcher.js"), "--mode", "rpc" },
		},
	},
	config = function(_, opts)
		require("pi").setup(opts)
		vim.keymap.set({ "n", "v" }, "<leader>pp", function()
			vim.cmd("Pi layout=side")
		end, { desc = "Pi side" })
		vim.keymap.set({ "n", "v" }, "<leader>pf", function()
			vim.cmd("Pi layout=float")
		end, { desc = "Pi float" })
		vim.keymap.set({ "n", "v" }, "<leader>pl", "<Cmd>PiToggleLayout<CR>", { desc = "Pi toggle layout" })
		vim.keymap.set({ "n", "v" }, "<leader>pc", "<Cmd>PiContinue<CR>", { desc = "Pi continue last session" })
		vim.keymap.set({ "n", "v" }, "<leader>pr", "<Cmd>PiResume<CR>", { desc = "Pi resume past session" })
		vim.keymap.set({ "n", "v" }, "<leader>pm", "<Cmd>PiSendMention<CR>", { desc = "Pi mention file/selection" })
		vim.keymap.set({ "n", "v" }, "<leader>pa", "<Cmd>PiAttention<CR>", { desc = "Pi open next attention request" })
	end,
}
