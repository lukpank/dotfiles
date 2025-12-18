return {
	opts = {
		specs = {
			all = {
				syntax = {
					operator = "#bf8040",
				},
			},
		},
	},
	init = function()
		local cs = require("config.colorscheme")
		cs.set_colorschemes("gruvbox", "gruvbox")
		cs.update_colorscheme()
	end,
}
