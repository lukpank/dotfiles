return {
  {
    "otavioschwanck/arrow.nvim",
    dependencies = {
      { "nvim-tree/nvim-web-devicons" },
    },
    opts = {
      show_icons = true,
      leader_key = '-',        -- Recommended to be a single key
      buffer_leader_key = '+', -- Per Buffer Mappings
    },
    keys = {
      { "<leader>1", function() require("arrow.persist").go_to(1) end, desc = "Arrow go to 1" },
      { "<leader>2", function() require("arrow.persist").go_to(2) end, desc = "Arrow go to 2" },
      { "<leader>3", function() require("arrow.persist").go_to(3) end, desc = "Arrow go to 3" },
      { "<leader>4", function() require("arrow.persist").go_to(4) end, desc = "Arrow go to 4" },
      { "<leader>5", function() require("arrow.persist").go_to(5) end, desc = "Arrow go to 5" },
      { "<leader>6", function() require("arrow.persist").go_to(6) end, desc = "Arrow go to 6" },
      { "<leader>7", function() require("arrow.persist").go_to(7) end, desc = "Arrow go to 7" },
      { "<leader>8", function() require("arrow.persist").go_to(8) end, desc = "Arrow go to 8" },
      { "<leader>9", function() require("arrow.persist").go_to(9) end, desc = "Arrow go to 9" },
    },
  },

  {
    "leath-dub/snipe.nvim",
    keys = {
      { "_", function() require("snipe").open_buffer_menu() end, desc = "Open Snipe buffer menu" }
    },
    opts = {}
  },

  {
    "chentoast/marks.nvim",
    event = "VeryLazy",
    config = true,
    keys = {
      { '<leader>ma', '<cmd>MarksListAll<CR>' },
      { '<leader>mb', '<cmd>MarksListBuf<CR>' },
      { '<leader>mg', '<cmd>MarksListGlobal<CR>' },
    },
  },

  {
    "bassamsdata/namu.nvim",
    config = function()
      require("namu").setup({
        -- Enable the modules you want
        namu_symbols = {
          enable = true,
          options = {}, -- here you can configure namu
        },
        -- Optional: Enable other modules if needed
        ui_select = { enable = false }, -- vim.ui.select() wrapper
      })
      -- === Suggested Keymaps: ===
      vim.keymap.set("n", "<leader>;", ":Namu symbols<cr>", {
        desc = "Jump to LSP symbol",
        silent = true,
      })
      vim.keymap.set("n", "<leader>.", ":Namu workspace<cr>", {
        desc = "LSP Symbols - Workspace",
        silent = true,
      })
    end,
  }
}
