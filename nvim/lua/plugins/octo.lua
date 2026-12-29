return {
	"pwntester/octo.nvim",
	cmd = "Octo",
	opts = {
		picker = "telescope",
		enable_builtin = true,
	},
	keys = {
		{
			"<leader>os",
			function()
				require("octo.utils").create_base_search_command({ include_current_repo = true })
			end,
			desc = "Search GitHub",
		},
	},
	dependencies = {
		"nvim-lua/plenary.nvim",
		"nvim-telescope/telescope.nvim",
		"nvim-tree/nvim-web-devicons",
	},
}
