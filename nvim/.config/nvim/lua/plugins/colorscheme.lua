vim.pack.add({ "https://github.com/ellisonleao/gruvbox.nvim" })

local cs = require("config.colorscheme")
cs.set_colorschemes("gruvbox", "gruvbox")
cs.update_colorscheme()
