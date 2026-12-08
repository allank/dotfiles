return {
	-- Colorscheme: matches Rex's "Monokai Pro Machine" theme (dot_config/rex/themes)
	{
		"loctvl842/monokai-pro.nvim",
		priority = 1000,
		lazy = false,
		opts = {},
		config = function(_, opts)
			require("monokai-pro").setup(opts)
			vim.cmd.colorscheme("monokai-pro-machine")
		end,
	},

	-- Git gutters
	{
		"lewis6991/gitsigns.nvim",
		event = { "BufReadPre", "BufNewFile" },
		opts = {
			signs = {
				add = { text = "+" },
				change = { text = "~" },
				delete = { text = "_" },
				topdelete = { text = "‾" },
				changedelete = { text = "~" },
			},
		},
	},

	-- Mini plugins
	{
		"nvim-mini/mini.nvim",
		config = function()
			require("mini.ai").setup({ n_lines = 500 })
			require("mini.surround").setup()
			require("mini.comment").setup()
			require("mini.pairs").setup()
			require("mini.icons").setup()

			local statusline = require("mini.statusline")
			statusline.setup({ use_icons = vim.g.have_nerd_font })
			statusline.section_location = function()
				return "%2l:%-2v"
			end
		end,
	},
}
