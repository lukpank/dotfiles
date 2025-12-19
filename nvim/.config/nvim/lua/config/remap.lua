local set = vim.keymap.set

set("n", "<M-h>", "<C-w>h")
set("n", "<M-k>", "<C-w>k")
set("n", "<M-j>", "<C-w>j")
set("n", "<M-l>", "<C-w>l")

set("n", "<Esc>", "<cmd>nohlsearch<cr>")
set("n", "<leader>k", "<cmd>cp<cr>")
set("n", "<leader>j", "<cmd>cn<cr>")
set("n", "<leader>x", "<cmd>copen<cr>")
set("n", "<leader>X", "<cmd>cclose<cr>")

set("n", "<leader>a", "<cmd>AutoSession search<cr>")

require("config.remap.snacks")
