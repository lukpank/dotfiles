vim.pack.add({ "https://github.com/rmagatti/auto-session" })

vim.keymap.set("n", "<leader>wp", "<cmd>AutoSession search<cr>")

local ok, sess = pcall(require, "auto-session")
if ok then
	sess.setup({
		suppressed_dirs = { "~/", "~/src", "~/Downloads", "/" },
	})
else
	print("plugin auto-session missing")
end
