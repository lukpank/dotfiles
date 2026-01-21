vim.pack.add({ "https://github.com/sschleemilch/slimline.nvim" })

local ok, slimline = pcall(require, "slimline")
if ok then
	slimline.setup()
else
	print("plugin slimline missing")
end
