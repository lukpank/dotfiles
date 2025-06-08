return {
  'backdround/global-note.nvim',
  keys = {
    {
      "<leader>tn",
      function()
        require('global-note').toggle_note()
      end,
      desc = '[T]oggle global [N]ote',
    },
  },
}
