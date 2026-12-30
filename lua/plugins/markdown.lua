return {
	{
		"MeanderingProgrammer/render-markdown.nvim",
		ft = { "markdown", "pi-chat-history" },
		opts = {
			file_types = { "markdown", "pi-chat-history" },
			render_modes = { "n", "v", "c", "t" },
			anti_conceal = {
				disabled_modes = { "n", "v", "c", "t" },
			},
			heading = {
				width = "full",
				position = "inline",
			},
			code = {
				position = "left",
				language = true,
				language_icon = true,
				language_name = true,
				language_info = true,
				language_border = " ",
				language_left = "",
				language_right = "",
			},
			pipe_table = {
				preset = "round",
				head = "RenderMarkdownTableHead",
				row = "RenderMarkdownTableRow",
			},
			win_options = {
				concealcursor = {
					rendered = "nvc",
				},
			},
			overrides = {
				filetype = {
					["pi-chat-history"] = {
						code = {
							inline_left = " ",
							inline_right = " ",
						},
					},
				},
			},
		},
	},
}
