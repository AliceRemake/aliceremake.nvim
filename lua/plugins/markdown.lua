return {
	"iamcco/markdown-preview.nvim",
	cmd = { "MarkdownPreview", "MarkdownPreviewToggle", "MarkdownPreviewStop" },
	ft = { "markdown" },
	build = "cd app && npm install --no-package-lock",
	init = function()
		vim.g.mkdp_filetypes = { "markdown" }
		vim.api.nvim_create_user_command("Mdp", "MarkdownPreviewToggle", {})
	end,
}
