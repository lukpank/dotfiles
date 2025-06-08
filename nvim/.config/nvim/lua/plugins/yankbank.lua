return {
  "ptdewey/yankbank-nvim",
  dependencies = "kkharji/sqlite.lua",
  config = function()
    require('yankbank').setup({
      persist_type = "sqlite",
    })
  end,
  keys = {
    { "<leader>yb", "<cmd>YankBank<CR>", desc = "Yank[B]ank" },
  },
}
