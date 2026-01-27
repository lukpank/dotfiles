vim.pack.add({ "https://github.com/NMAC427/guess-indent.nvim" })

local ok, guess_indent = pcall(require, "guess-indent")
if ok then
	guess_indent.setup()
else
	print("plugin guess-indent missing")
end
