return {
	"neovim/nvim-lspconfig",
	config = function()
		vim.lsp.config("basedpyright", {
			cmd_env = { LC_ALL = "en_US.UTF-8" },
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
		vim.api.nvim_create_autocmd({ "FocusGained", "BufEnter", "TermClose", "TermLeave" }, {
			command = "silent! checktime",
		})
	end,
}
