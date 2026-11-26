return {
  "folke/which-key.nvim",
  event = "VeryLazy",
  opts = {
    spec = {
      { '<leader>b', group = 'buffer' },
      { '<leader>f', group = 'find' },
      { '<leader>g', group = 'git' },
      { '<leader>l', group = 'lsp' },
      { '<leader>n', group = 'notify' },
      { '<leader>q', group = 'quit' },
      { '<leader>u', group = 'toggle' },
      { '<leader>y', group = 'yank path' },
      { '<leader><tab>', group = 'tabs' },
      { '<leader><leader>', group = 'plugins' },
    },
  },
  keys = {
    {
      "<leader>?",
      function()
        require("which-key").show({ global = false })
      end,
      desc = "Buffer Local Keymaps (which-key)",
    },
  },
}
