local M = {}

local home = os.getenv("HOME")
local filename = home .. "/.lightmode"

local colorschemes = nil

function M.set_colorschemes(dark, light)
	colorschemes = { dark = dark, light = light }
end

function M.terminalbg()
	if vim.uv.fs_stat(filename) then
		return "light"
	else
		return "dark"
	end
end

function M.update_colorscheme(only_if_changed)
	local next = M.terminalbg()
	if not only_if_changed or next ~= vim.o.background then
		vim.o.background = next
		if colorschemes then
			vim.cmd.colorscheme(colorschemes[next])
		end
	end
end

function M.toggle_colorscheme()
	if vim.o.background == "dark" then
		vim.o.background = "light"
	else
		vim.o.background = "dark"
	end
	if colorschemes then
		vim.cmd.colorscheme(colorschemes[vim.o.background])
	end
end

local w = vim.uv.new_fs_event()

local function watch(fname)
	w:start(
		fname,
		{},
		vim.schedule_wrap(function(...)
			M.update_colorscheme(true)
			w:stop()
			watch(fname)
		end)
	)
end

watch(home)

return M
