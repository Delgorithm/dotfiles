local theme_file = vim.fn.stdpath("state") .. "/background"

return {
	"ellisonleao/gruvbox.nvim",
	lazy = false,
	priority = 1000,
	config = function()
		local ok, lines = pcall(vim.fn.readfile, theme_file)
		vim.o.background = (ok and lines[1] == "dark") and "dark" or "light"
		vim.cmd([[colorscheme gruvbox]])
	end,
	keys = {
		{
			"<leader>st",
			function()
				vim.o.background = vim.o.background == "light" and "dark" or "light"
				vim.cmd([[colorscheme gruvbox]])
				vim.fn.writefile({ vim.o.background }, theme_file)
			end,
			desc = "Toggle theme",
		},
	},
}
