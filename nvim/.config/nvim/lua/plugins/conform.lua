vim.pack.add({ "https://github.com/stevearc/conform.nvim" })

local ok, conform = pcall(require, "conform")
if ok then
	conform.setup({
		formatters_by_ft = {
			lua = { "stylua" },
		},
		format_on_save = {
			timeout_ms = 500,
			lsp_format = "fallback",
		},
	})
else
	print("plugin conform missing")
end
