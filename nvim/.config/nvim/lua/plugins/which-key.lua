vim.pack.add({ "https://github.com/folke/which-key.nvim" })

local ok, whichkey = pcall(require, "which-key")
if ok then
	whichkey.setup({ preset = "helix", delay = 1000 })
else
	print("plugin whichkey missing")
end
