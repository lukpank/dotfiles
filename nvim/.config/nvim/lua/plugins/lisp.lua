return {
  {
    'monkoose/nvlime',
    ft = { 'lisp' },
    lazy = false,
    dependencies = {
      'monkoose/parsley',
      'hrsh7th/nvim-cmp',
    },
    init = function()
      vim.g.nvlime_config = {
        cmp = { enabled = true },
      }
    end,
  },
  {
    "julienvincent/nvim-paredit",
    config = function()
      require("nvim-paredit").setup()
    end
  },
}
