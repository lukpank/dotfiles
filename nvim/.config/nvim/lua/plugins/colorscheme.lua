vim.pack.add({ "https://github.com/EdenEast/nightfox.nvim" })

local cs = require("config.colorscheme")
cs.set_colorschemes("terafox", "dayfox")
cs.update_colorscheme()
