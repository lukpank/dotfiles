vim.pack.add({
	"https://github.com/ibhagwan/fzf-lua",
	"https://github.com/elanmed/fzf-lua-frecency.nvim",
})

local ok, fzf = pcall(require, "fzf-lua")
local ok2, frecency = pcall(require, "fzf-lua-frecency")
if ok then
	fzf.setup({
		keymap = {
			builtin = {
				true,
				["<M-m>"] = "toggle-fullscreen",
			},
			fzf = {
				true,
				-- Use <c-q> to select all items and add them to the quickfix list
				["ctrl-q"] = "select-all+accept",
			},
		}
	})
	fzf.register_ui_select()
	local odin_pkg = "~/cloned/Odin"
	local function go_root()
		return vim.fn.trim(vim.fn.system("go env GOROOT"))
	end
	local go_root_pkg = nil
	local function go_mod()
		return vim.fs.joinpath(vim.fn.trim(vim.fn.system("go env GOPATH")), "pkg/mod")
	end
	local go_mod_pkg = nil
	local function go_grep(cwd)
		local input = vim.fn.input("Go grep declarations> ")
		if #input == 0 then
			return
		end
		local search1 = "^(func|type) .*(?<= )(?=[A-Z])[a-zA-Z0-9_]*" .. input .. "[a-zA-Z0-9_]*( |\\()"
		local search2 = "^[\\t]+(?=[A-Z])[a-zA-Z0-9_]*" .. input .. "[a-zA-Z0-9_]* +="
		local search = "(" .. search1 .. "|" .. search2 .. ")"
		fzf.grep({
			cwd = cwd,
			cmd = "rg -P -g '*.go'",
			search = search,
			no_esc = true,
			profile = 'ivy',
		})
	end
	local function odin_grep(cwd)
		local input = vim.fn.input("Odin grep declarations> ")
		if #input == 0 then
			return
		end
		local search = "^[ \\t]*[a-zA-Z0-9_]*" .. input .. "[a-zA-Z0-9_]* +::"
		fzf.grep({
			cwd = cwd,
			cmd = "rg -g '*.odin'",
			search = search,
			no_esc = true,
			profile = 'ivy',
		})
	end
	local set = vim.keymap.set
	set("n", "<leader>ba", fzf.buffers, { desc = "FzfLua buffers" })
	set("n", "<leader>bh", fzf.history, { desc = "FzfLua history" })
	set("n", "<leader>bj", fzf.jumps, { desc = "FzfLua jumps" })
	set("n", "<leader>ca", fzf.lsp_code_actions, { desc = "FzfLua LSP code actions" })
	set("n", "<leader>cb", fzf.complete_bline, { desc = "FzfLua complete buffer line" })
	set("n", "<leader>cc", fzf.commands, { desc = "FzfLua commands" })
	set("n", "<leader>cf", fzf.complete_file, { desc = "FzfLua complete file" })
	set("n", "<leader>cF", fzf.complete_path, { desc = "FzfLua complete path" })
	set("n", "<leader>ch", fzf.command_history, { desc = "FzfLua command history" })
	set("n", "<leader>cH", fzf.highlights, { desc = "FzfLua color highlights" })
	set("n", "<leader>cl", fzf.complete_line, { desc = "FzfLua complete line" })
	set("n", "<leader>co", fzf.nvim_options, { desc = "FzfLua nvim options" })
	set("n", "<leader>cr", fzf.profiles, { desc = "FzfLua fzf profiles" })
	set("n", "<leader>cs", fzf.colorschemes, { desc = "FzfLua color schemes" })
	set("n", "<leader>ct", fzf.tabs, { desc = "FzfLua tabs" })
	set("n", "<leader>da", fzf.diagnostics_document, { desc = "FzfLua document diagnostics" })
	set("n", "<leader>dw", fzf.diagnostics_workspace, { desc = "FzfLua workspace diagnostics" })
	set("n", "<leader>ec", function()
		fzf.files({ cwd = vim.fn.stdpath("config") })
	end, { desc = "FzfLua nvim config files" })
	set("n", "<leader>ep", function()
		fzf.files({ cwd = vim.fs.joinpath(vim.fn.stdpath("data"), "site") })
	end, { desc = "FzfLua find files" })
	set("n", "<leader>es", function()
		fzf.files({ cwd = '~/.config/kitty/sessions' })
	end, { desc = "FzfLua kitty sessions" })
	set("n", "<leader>eS", "<cmd>Oil ~/.config/kitty/sessions<cr>", { desc = "Kitty sessions (dir)" })
	set("n", "<leader>fa", fzf.git_files, { desc = "FzfLua git files" })
	set("n", "<leader>ff", fzf.files, { desc = "FzfLua find files" })
	set("n", "<leader>fg", fzf.global, { desc = "FzfLua global" })
	set("n", "<leader>fo", frecency.frecency, { desc = "FzfLua frecency oldfiles" })
	set("n", "<leader>ft", fzf.filetypes, { desc = "FzfLua file types" })
	set("n", "<leader>;", function()
		frecency.frecency({ cwd_only = true })
	end, { desc = "FzfLua frecency files" })
	set("n", "<leader>gb", fzf.git_branches, { desc = "FzfLua git branches" })
	set("n", "<leader>gB", fzf.git_blame, { desc = "FzfLua git blame" })
	set("n", "<leader>gc", fzf.git_bcommits, { desc = "FzfLua git buffer commits" })
	set("n", "<leader>gC", fzf.git_commits, { desc = "FzfLua git commits" })
	set("n", "<leader>gd", fzf.git_diff, { desc = "FzfLua git diff" })
	set("n", "<leader>gh", fzf.git_hunks, { desc = "FzfLua git hunks" })
	set("n", "<leader>gC", fzf.git_commits, { desc = "FzfLua git commits" })
	set("n", "<leader>gs", fzf.git_status, { desc = "FzfLua git status" })
	set("n", "<leader>gS", fzf.git_stash, { desc = "FzfLua git stash" })
	set("n", "<leader>gt", fzf.git_tags, { desc = "FzfLua git tags" })
	set("n", "<leader>gw", fzf.git_worktrees, { desc = "FzfLua git worktrees" })
	set("n", "<leader>ha", fzf.helptags, { desc = "FzfLua help tags" })
	set("n", "<leader>hk", fzf.keymaps, { desc = "FzfLua keymaps" })
	set("n", "<leader>ma", fzf.marks, { desc = "FzfLua marks" })
	set("n", "<leader>mp", fzf.manpages, { desc = "FzfLua man pages" })
	set("n", "<leader>qa", fzf.quickfix, { desc = "FzfLua quickfix" })
	set("n", "<leader>qs", fzf.quickfix_stack, { desc = "FzfLua quickfix stack" })
	set("n", "<leader>ql", fzf.loclist, { desc = "FzfLua loclist" })
	set("n", "<leader>qh", fzf.loclist_stack, { desc = "FzfLua loclist stack" })
	set("n", "<leader>ra", fzf.resume, { desc = "FzfLua resume" })
	set("n", "<leader>rr", fzf.registers, { desc = "FzfLua registers" })
	set("n", "<leader>ta", fzf.treesitter, { desc = "FzfLua treesitter symbols" })
	set("n", "<leader>sa", fzf.live_grep, { desc = "FzfLua live grep" })
	set("n", "<leader>sb", fzf.blines, { desc = "FzfLua buffer lines" })
	set("n", "<leader>sB", fzf.grep_curbuf, { desc = "FzfLua grep current buffer" })
	set("n", "<leader>sg", fzf.grep, { desc = "FzfLua grep" })
	set("n", "<leader>sh", fzf.search_history, { desc = "FzfLua search history" })
	set("n", "<leader>sl", fzf.grep_loclist, { desc = "FzfLua grep loclist" })
	set("n", "<leader>sn", fzf.live_grep_native, { desc = "FzfLua live grep native" })
	set("n", "<leader>so", fzf.lines, { desc = "FzfLua open buffers lines" })
	set("n", "<leader>sp", fzf.grep_project, { desc = "FzfLua grep project" })
	set("n", "<leader>sq", fzf.grep_quickfix, { desc = "FzfLua grep quickfix" })
	set("n", "<leader>sr", function() fzf.grep({ resume = true }) end, { desc = "FzfLua grep resume" })
	set("n", "<leader>sc", fzf.spellcheck, { desc = "FzfLua spell check" })
	set("n", "<leader>ss", fzf.spell_suggest, { desc = "FzfLua spell suggest" })
	set({ "n", "v" }, "<leader>sv", fzf.grep_visual, { desc = "FzfLua grep visual" })
	set("n", "<leader>sw", fzf.grep_cword, { desc = "FzfLua grep cword" })
	set("n", "<leader>sW", fzf.grep_cWORD, { desc = "FzfLua grep cword" })
	set("n", "<leader>U", fzf.undotree, { desc = "FzfLua undo tree" })
	set("n", "<leader>wa", fzf.lsp_live_workspace_symbols, { desc = "FzfLua document symbols" })
	set("n", "<leader>wd", fzf.lsp_document_symbols, { desc = "FzfLua document symbols" })
	set("n", "<leader>wf", fzf.lsp_finder, { desc = "FzfLua LSP finder" })
	set("n", "<leader>wp", fzf.lsp_workspace_symbols, { desc = "FzfLua workspace symbols" })
	set("n", "<leader>wz", fzf.zoxide, { desc = "FzfLua zoxide" })
	set("n", "gd", fzf.lsp_definitions, { desc = "Goto Definition" })
	set("n", "gD", fzf.lsp_declarations, { desc = "Goto Declarations" })
	set("n", "grr", fzf.lsp_references, { desc = "References" })
	set("n", "gri", fzf.lsp_implementations, { desc = "Goto Implementation" })
	set("n", "grI", fzf.lsp_incoming_calls, { desc = "Incomming calls" })
	set("n", "grO", fzf.lsp_outgoing_calls, { desc = "Outgouing calls" })
	set("n", "grs", fzf.lsp_type_sub, { desc = "Outgouing calls" })
	set("n", "grp", fzf.lsp_type_super, { desc = "Outgouing calls" })
	set("n", "grt", fzf.lsp_typedefs, { desc = "Goto Type Definition" })

	set("n", "<leader>Gf", function()
		fzf.files({ cwd = go_root(), cmd = "fd --type f -e go" })
	end, { desc = "FzfLua Go files" })
	set("n", "<leader>GF", function()
		fzf.files({ cwd = go_mod(), cmd = "fd --type f -e go" })
	end, { desc = "FzfLua Go mod files" })
	set("n", "<leader>Gl", function()
		fzf.files({ cmd = "fd --type f -e go" })
	end, { desc = "FzfLua Go current dir files" })
	set("n", "<leader>Gs", function()
		go_grep(go_root())
	end, { desc = "FzfLua Go grep declarations" })
	set("n", "<leader>GS", function()
		go_grep(go_mod())
	end, { desc = "FzfLua Go grep mod declarations" })
	set("n", "<leader>Gd", function()
		go_grep(nil)
	end, { desc = "FzfLua Go current dir grep declarations" })
	set("n", "<leader>Gm", function()
		go_grep(go_mod_pkg or go_mod())
	end, { desc = "FzfLua Go grep mod declarations" })
	set("n", "<leader>GM", function()
		fzf.zoxide({
			cmd = "fd '' --type d " .. vim.fn.shellescape(go_mod()) .. [[ | awk '{print "\t"$1}']],
			actions = {
				["enter"] = function(a)
					go_mod_pkg = vim.fn.trim(a[1])
					go_grep(go_mod_pkg)
				end
			}
		})
	end, { desc = "FzfLua Go select package and grep package declarations" })
	set("n", "<leader>Gp", function()
		go_grep(go_root_pkg or go_root())
	end, { desc = "FzfLua Go grep package declarations" })
	set("n", "<leader>GP", function()
		fzf.zoxide({
			cmd = "fd '' --type d " .. vim.fn.shellescape(go_root()) .. [[ | awk '{print "\t"$1}']],
			actions = {
				["enter"] = function(a)
					go_root_pkg = vim.fn.trim(a[1])
					go_grep(go_root_pkg)
				end
			}
		})
	end, { desc = "FzfLua Go select package and grep package declarations" })

	set("n", "<leader>of", function()
		fzf.files({ cwd = "~/cloned/Odin", cmd = "fd --type f -e odin" })
	end, { desc = "FzfLua Odin files" })
	set("n", "<leader>ol", function()
		fzf.files({ cmd = "fd --type f -e odin" })
	end, { desc = "FzfLua Odin current dir files" })
	set("n", "<leader>os", function()
		odin_grep("~/cloned/Odin")
	end, { desc = "FzfLua Odin grep declarations" })
	set("n", "<leader>od", function()
		odin_grep(nil)
	end, { desc = "FzfLua Odin grep declarations" })
	set("n", "<leader>op", function()
		odin_grep(odin_pkg)
	end, { desc = "FzfLua Odin grep package declarations" })
	set("n", "<leader>oP", function()
		fzf.zoxide({
			cmd = [[fd '' --type d ~/cloned/Odin | awk '{print "\t"$1}']],
			actions = {
				["enter"] = function(a)
					odin_pkg = vim.fn.trim(a[1])
					odin_grep(odin_pkg)
				end
			}
		})
	end, { desc = "FzfLua Odin select package and grep package declarations" })
else
	print("plugin fzf-lua missing")
end
if not ok2 then
	print("plugin fzf-lua-frecency missing")
end

--vim.keymap.set("n", "<leader>-", "<cmd>Oil<cr>", { desc = "Oil file manager" })
