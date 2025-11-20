return {
	{
		"EdenEast/nightfox.nvim",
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
			cs.set_colorschemes("nightfox", "dayfox")
			cs.update_colorscheme()
		end,
	},
}
