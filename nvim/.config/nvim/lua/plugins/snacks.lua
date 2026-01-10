vim.pack.add({ "https://github.com/folke/snacks.nvim" })

local ok, snacks = pcall(require, "snacks")
if ok then
	snacks.setup({
		picker = { enabled = true },
	})
else
	print("plugin snacks missing")
end

local set = vim.keymap.set

set("n", "<leader>ea", function()
	Snacks.explorer()
end, { desc = "File Explorer" })

set("n", "<leader>ga", function()
	Snacks.lazygit()
end, { desc = "Lazygit" })

set("n", "<leader>gh", function()
	Snacks.picker.git_diff()
end, { desc = "Git Diff (Hunks)" })

set("n", "<leader>gl", function()
	Snacks.picker.git_log_line()
end, { desc = "Git Log Line" })

set("n", "<leader>gL", function()
	Snacks.picker.git_log()
end, { desc = "Git Log" })

set("n", "<leader>gr", function()
	Snacks.lazygit.log_file()
end, { desc = "Git Log File (reflog)" })

set({ "n", "v" }, "<leader>gw", function()
	Snacks.picker.grep_word()
end, { desc = "Grep Visual Selection or Word" })

set({ "n", "v" }, "<leader>gx", function()
	Snacks.gitbrowse()
end, { desc = "Git Browse" })

set("n", "<leader>xr", function()
	Snacks.picker.recent()
end, { desc = "Recent files" })

set("n", "<leader>xR", function()
	Snacks.picker.resume()
end, { desc = "Resume" })

set("n", "<leader>U", function()
	Snacks.picker.undo()
end, { desc = "Undo History" })

set("n", "<leader>xC", function()
	Snacks.picker.colorschemes()
end, { desc = "Colorschemes" })

set("n", "<leader>n", function()
	Snacks.notifier.show_history()
end, { desc = "Notification History" })

set("n", "<leader>N", function()
	Snacks.picker.notifications()
end, { desc = "Notifications" })

set("n", "<leader>$", function()
	Snacks.rename.rename_file()
end, { desc = "Rename File" })

set("n", "<leader>z", function()
	Snacks.zen.zoom()
end, { desc = "Toggle Zoom" })

set("n", "<leader>.", function()
	Snacks.scratch()
end, { desc = "Toggle Scratch Buffer" })

set("n", "<leader>x.", function()
	Snacks.scratch.select()
end, { desc = "Select Scratch Buffer" })

-- LSP

set("n", "gD", function()
	Snacks.picker.lsp_declarations()
end, { desc = "Goto Declaration" })

-- Terminal

set({ "n", "t" }, "<c-/>", function()
	Snacks.terminal()
end, { desc = "Toggle Terminal" })

set({ "n", "t" }, "<c-_>", function()
	Snacks.terminal()
end, { desc = "which_key_ignore" })

vim.api.nvim_create_autocmd("VimEnter", {
	callback = function()
		-- Setup some globals for debugging (lazy-loaded)
		_G.dd = function(...)
			Snacks.debug.inspect(...)
		end
		_G.bt = function()
			Snacks.debug.backtrace()
		end

		-- Override print to use snacks for `:=` command
		if vim.fn.has("nvim-0.11") == 1 then
			vim._print = function(_, ...)
				dd(...)
			end
		else
			vim.print = _G.dd
		end

		-- Create some toggle mappings
		Snacks.toggle.option("spell", { name = "Spelling" }):map("<leader>us")
		Snacks.toggle.option("wrap", { name = "Wrap" }):map("<leader>uw")
		Snacks.toggle.option("relativenumber", { name = "Relative Number" }):map("<leader>uL")
		Snacks.toggle.diagnostics():map("<leader>ud")
		Snacks.toggle.line_number():map("<leader>ul")
		Snacks.toggle
			.option("conceallevel", { off = 0, on = vim.o.conceallevel > 0 and vim.o.conceallevel or 2 })
			:map("<leader>uc")
		Snacks.toggle.treesitter():map("<leader>uT")
		Snacks.toggle.option("background", { off = "light", on = "dark", name = "Dark Background" }):map("<leader>ub")
		Snacks.toggle.inlay_hints():map("<leader>uh")
		Snacks.toggle.indent():map("<leader>ug")
		Snacks.toggle.dim():map("<leader>uD")
	end,
})
