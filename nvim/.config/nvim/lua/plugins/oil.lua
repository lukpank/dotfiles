vim.pack.add({ "https://github.com/stevearc/oil.nvim" })

local ok, oil = pcall(require, "oil")
if ok then
	oil.setup()
else
	print("plugin oil missing")
end

vim.keymap.set("n", "<leader>-", "<cmd>Oil<cr>", { desc = "Oil file manager" })
