vim.pack.add({ "https://github.com/chrisgrieser/nvim-various-textobjs" })

local ok, oil = pcall(require, "various-textobjs")
if ok then
	oil.setup({ keymaps = { useDefaults = true } })
else
	print("plugin nvim-various-textobjs missing")
end
