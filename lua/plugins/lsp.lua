return {
	"neovim/nvim-lspconfig",
	config = function()
		vim.lsp.config("basedpyright", {
			settings = {
				basedpyright = {
					analysis = { typeCheckingMode = "strict", diagnosticMode = "workspace" },
				},
			},
		})
		vim.lsp.config("lua_ls", {
			settings = {
				Lua = {
					runtime = { version = "LuaJIT" },
					workspace = { checkThirdParty = false, library = { vim.env.VIMRUNTIME } },
					diagnostics = { globals = { "vim" } },
				},
			},
		})
		vim.diagnostic.config({ virtual_text = true })
		vim.keymap.set("n", "gd", vim.lsp.buf.definition)
		vim.keymap.set("n", "gr", vim.lsp.buf.references)
	end,
}
