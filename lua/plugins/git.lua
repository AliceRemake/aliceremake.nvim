return {
	{
		'lewis6991/gitsigns.nvim',
		opts = {
			diffthis = { unified = true },
		},
		keys = {
			{ "<leader>hd", "<Cmd>Gitsigns diff --diff=unified<CR>", desc = "Git diff" },
		},
	},
}
