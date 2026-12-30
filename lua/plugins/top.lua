return {
	"szaffarano/top.nvim",
	lazy = false,
	config = function()
		require("top").setup({
			bin = "btop4win",
			ui = { border = "rounded" },
		})
		vim.api.nvim_create_user_command("TaskCPU", function()
			require("top").setup({ bin = "btop4win" })
			require("top").show()
		end, { desc = "Open btop4win in a floating window" })
		vim.api.nvim_create_user_command("TaskGPU", function()
			require("top").setup({ bin = "nvitop" })
			require("top").show()
		end, { desc = "Open nvitop in a floating window" })
	end,
}
