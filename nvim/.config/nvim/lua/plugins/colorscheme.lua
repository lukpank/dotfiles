vim.pack.add({
	"https://github.com/EdenEast/nightfox.nvim",
	"https://github.com/rebelot/kanagawa.nvim",
	"https://github.com/kepano/flexoki-neovim",
	"https://github.com/rktjmp/lush.nvim",
	"https://github.com/zenbones-theme/zenbones.nvim",
	"https://github.com/xero/miasma.nvim",
})

local cs = require("config.colorscheme")
cs.set_colorschemes("lupanbones", "lupanbones")
cs.update_colorscheme()
