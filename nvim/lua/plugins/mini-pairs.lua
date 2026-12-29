return {
	"echasnovski/mini.pairs",
	version = "*",
	config = function()
		local pairs = require("mini.pairs")
		pairs.setup()

		vim.keymap.set("i", "<CR>", function()
			if vim.fn.pumvisible() == 1 then
				if vim.fn.complete_info({ "selected" }).selected ~= -1 then
					return vim.keycode("<C-y>")
				end
				return vim.keycode("<C-e>") .. pairs.cr()
			end
			return pairs.cr()
		end, { expr = true, replace_keycodes = false })
	end,
}
