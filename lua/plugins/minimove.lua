local vertical = {
	{ '<M-k>', 'up', 'Move line up' },
	{ '<M-j>', 'down', 'Move line down' },
	{ '<M-Up>', 'up', 'Move line up' },
	{ '<M-Down>', 'down', 'Move line down' },
}

local horizontal = {
	{ '<M-h>', 'left', 'Move line left' },
	{ '<M-l>', 'right', 'Move line right' },
	{ '<M-Left>', 'left', 'Move line left' },
	{ '<M-Right>', 'right', 'Move line right' },
}

return {
	'nvim-mini/mini.move',
	version = '*',
	opts = {
		mappings = {
			left = '',
			right = '',
			down = '',
			up = '',
			line_left = '',
			line_right = '',
			line_down = '',
			line_up = '',
		},
		options = { reindent_linewise = true },
	},
	config = function(_, opts)
		require('mini.move').setup(opts)
		local map = vim.keymap.set

		for _, set in ipairs({ vertical, horizontal }) do
			for _, m in ipairs(set) do
				local key, dir, desc = m[1], m[2], m[3]
				map('n', key, function()
					MiniMove.move_line(dir)
				end, { desc = desc })
				map('x', key, function()
					MiniMove.move_selection(dir)
				end, { desc = desc:gsub('^Move line', 'Move selection') })
			end
		end
	end,
}
