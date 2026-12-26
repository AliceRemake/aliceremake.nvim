return {
	'nvim-telescope/telescope.nvim',
	version = '*',
	dependencies = {
		'nvim-lua/plenary.nvim',
		-- optional but recommended
		{
			'nvim-telescope/telescope-fzf-native.nvim',
			build = 'cmake -S. -Bbuild -DCMAKE_BUILD_TYPE=Release && cmake --build build --config Release --target install'
		},
	},
	opts = {
		extensions = {
			fzf = {
				fuzzy = true,
				override_generic_sorter = true,
				override_file_sorter = true,
				case_mode = "smart_case",
			},
		},
	},
	config = function(_, opts)
		require("telescope").setup(opts)
		require("telescope").load_extension("fzf")
		local builtin = require("telescope.builtin")
		vim.keymap.set("n", "<leader>ff", builtin.find_files)
		vim.keymap.set("n", "<leader>fg", builtin.live_grep)
		vim.keymap.set("n", "<leader>fb", builtin.buffers)
		vim.keymap.set("n", "<leader>fr", builtin.oldfiles)
		vim.keymap.set("n", "<leader>fh", builtin.help_tags)
		vim.keymap.set("n", "<leader>fs", function()
			local target
			local function supports(bufnr)
				if not vim.api.nvim_buf_is_loaded(bufnr) then
					return false
				end
				for _, client in ipairs(vim.lsp.get_clients({ bufnr = bufnr })) do
					if client:supports_method("workspace/symbol", bufnr) then
						return true
					end
				end
				return false
			end
			if supports(vim.api.nvim_get_current_buf()) then
				target = vim.api.nvim_get_current_buf()
			else
				for _, bufnr in ipairs(vim.api.nvim_list_bufs()) do
					if supports(bufnr) then
						target = bufnr
						break
					end
				end
			end
			if not target then
				vim.notify("No active LSP client with workspace symbols", vim.log.levels.WARN)
				return
			end
			builtin.lsp_dynamic_workspace_symbols({ bufnr = target })
		end)
		pcall(vim.keymap.del, "n", "<leader>fS")
	end
}
