return {
  "folke/snacks.nvim",
  priority = 1000,
  lazy = false,
  opts = {
    animate = { enabled = true },
    bigfile = { enabled = true },
    dashboard = { enabled = true },
    explorer = { enabled = true, replace_netrw = true },
    indent = {
      enabled = true,
      indent = { enabled = false },
      scope = { enabled = true },
    },
    input = { enabled = true },
    notifier = { enabled = true },
    picker = {
      enabled = true,
      sources = {
        -- The fd on PATH is an aarch64 build and cannot run on this x64 machine,
        -- which makes the files picker silently empty. Use ripgrep instead.
        files = { cmd = "rg" },
      },
      win = {
        input = {
          keys = {
            -- Same list navigation as the completion menu
            ["<a-j>"] = { "list_down", mode = { "i", "n" } },
            ["<a-k>"] = { "list_up", mode = { "i", "n" } },
          },
        },
      },
    },
    quickfile = { enabled = true },
    scope = { enabled = true },
    statuscolumn = { enabled = true },
    words = { enabled = true },
  },
  -- stylua: ignore
  keys = {
    -- Explorer
    { "<leader>e",  function() Snacks.explorer() end,                                   desc = "Explorer" },
    { "<A-e>",      function() Snacks.explorer.reveal() end,                            desc = "Explorer Reveal File" },

    -- Find
    { "<leader>ff", function() Snacks.picker.files() end,                               desc = "Find Files" },
    { "<leader>fg", function() Snacks.picker.grep() end,                                desc = "Live Grep" },
    { "<leader>fw", function() Snacks.picker.grep_word() end,                           desc = "Grep Word/Selection", mode = { "n", "x" } },
    { "<leader>fb", function() Snacks.picker.buffers() end,                             desc = "Buffers" },
    { "<leader>fr", function() Snacks.picker.recent() end,                              desc = "Recent Files" },
    { "<leader>fh", function() Snacks.picker.help() end,                                desc = "Help Tags" },
    { "<leader>fk", function() Snacks.picker.keymaps() end,                             desc = "Keymaps" },
    { "<leader>fc", function() Snacks.picker.files({ cwd = vim.fn.stdpath("config") }) end, desc = "Config Files" },
    { "<leader>fd", function() Snacks.picker.diagnostics() end,                         desc = "Diagnostics" },
    { "<leader>fD", function() Snacks.picker.diagnostics_buffer() end,                  desc = "Buffer Diagnostics" },
    { "<leader>fq", function() Snacks.picker.qflist() end,                              desc = "Quickfix List" },
    { "<leader>fu", function() Snacks.picker.undo() end,                                desc = "Undo History" },
    { "<leader>f/", function() Snacks.picker.lines() end,                               desc = "Buffer Lines" },
    { "<leader>f.", function() Snacks.picker.resume() end,                              desc = "Resume Last Picker" },

    -- LSP symbols / hierarchy
    { "<leader>fs", function() Snacks.picker.lsp_symbols() end,                         desc = "LSP Document Symbols" },
    { "<leader>fS", function() Snacks.picker.lsp_workspace_symbols() end,               desc = "LSP Workspace Symbols" },
    { "<leader>li", function() Snacks.picker.lsp_incoming_calls() end,                  desc = "LSP Incoming Calls" },
    { "<leader>lo", function() Snacks.picker.lsp_outgoing_calls() end,                  desc = "LSP Outgoing Calls" },

    -- Git
    { "<leader>gl", function() Snacks.picker.git_log_file() end,                        desc = "Git Log (File)" },
    { "<leader>gL", function() Snacks.picker.git_log() end,                             desc = "Git Log" },
    { "<leader>gf", function() Snacks.picker.git_status() end,                          desc = "Git Status" },

    { "<leader>nh", function() Snacks.notifier.show_history() end,                      desc = "Notification History" },
  },
}
