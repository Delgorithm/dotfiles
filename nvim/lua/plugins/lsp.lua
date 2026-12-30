return {
	"neovim/nvim-lspconfig",
	dependencies = { "saghen/blink.cmp" },
	config = function()
		vim.lsp.config("*", {
			capabilities = require("blink.cmp").get_lsp_capabilities(),
		})

		vim.lsp.enable({ "lua_ls", "astro", "elixirls", "eslint", "html", "tailwindcss", "tsc", "css_variables", "nixd" })
	end,
}
