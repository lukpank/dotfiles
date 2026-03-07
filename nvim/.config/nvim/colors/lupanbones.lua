local colors_name = "lupanbones"
vim.g.colors_name = colors_name -- Required when defining a colorscheme

local lush = require "lush"
local hsluv = lush.hsluv -- Human-friendly hsl
local util = require "zenbones.util"

local bg = vim.o.background

-- Define a palette. Use `palette_extend` to fill unspecified colors
local palette
if bg == "light" then
	palette = util.palette_extend({
		bg = hsluv "#faf8f5",
		fg = hsluv "#1f212e",
		rose = hsluv "#bf8040",
		leaf = hsluv "#3d8f66",
		wood = hsluv "#acac53",
		water = hsluv "#6b8ac7",
		blossom = hsluv "#93806c",
		sky = hsluv "#7461d1",
	}, bg)
else
	palette = util.palette_extend({
		bg = hsluv "#1f212e",
		fg = hsluv "#9da0af",
		rose = hsluv "#bf8040",
		leaf = hsluv "#3d8f66",
		wood = hsluv "#d1d147",
		water = hsluv "#6b8ac7",
		blossom = hsluv "#93806c",
		sky = hsluv "#7461d1",
	}, bg)
end

-- Generate the lush specs using the generator util
local generator = require "zenbones.specs"
local base_specs = generator.generate(palette, bg, generator.get_global_config(colors_name, bg))

-- Optionally extend specs using Lush
local specs = lush.extends({ base_specs }).with(function()
	return {
		Statement { base_specs.Statement, fg = palette.rose },
		String { fg = palette.leaf },
		Special { fg = palette.water },
		Type { fg = palette.sky, gui = "italic" },
		Delimiter { fg = palette.blossom },
	}
end)

-- Pass the specs to lush to apply
lush(specs)

-- Optionally set term colors
require("zenbones.term").apply_colors(palette)
