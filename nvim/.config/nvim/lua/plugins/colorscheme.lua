vim.pack.add({
	"https://github.com/EdenEast/nightfox.nvim",
	"https://github.com/rebelot/kanagawa.nvim",
	"https://github.com/kepano/flexoki-neovim",
})

local cs = require("config.colorscheme")
cs.set_colorschemes("flexoki", "flexoki")
cs.update_colorscheme()
