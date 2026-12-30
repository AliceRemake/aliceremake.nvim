return {
	"stevearc/conform.nvim",
	cmd = { "ConformInfo", "Format" },
	init = function()
		vim.filetype.add({ extension = { jsonl = "jsonl" } })
	end,
	opts = {
		formatters_by_ft = {
			json = { "jq" },
			jsonl = { "jq" },
		},
	},
	config = function(_, opts)
		require("conform").setup(opts)
		vim.api.nvim_create_user_command("Format", function()
			require("conform").format({ async = true, lsp_format = "never" })
		end, {})
	end,
}
