return {
	"catgoose/nvim-colorizer.lua",
	event = "BufReadPre",
	opts = {
		user_default_options = {
			RGB = true,
			RRGGBB = true,
			names = true,
			css = true,
			tailwind = true,
		},
	},
}
