return {
  {
    'saghen/blink.cmp',
    version = '1.*',
    opts = {
      snippets = { preset = 'luasnip' },
      completion = {
        -- Selecting only highlights; the buffer changes on <Tab>.
        -- Ghost text previews the selected item without moving surrounding code.
        list = { selection = { preselect = true, auto_insert = false } },
        ghost_text = { enabled = true },
        menu = { border = 'rounded' },
        documentation = { auto_show = true, window = { border = 'rounded' } },
      },
      -- <Tab> accepts, <C-n>/<C-p> or <C-j>/<C-k> select (same as Snacks picker),
      -- <C-space> show, <C-e> hide, <C-b>/<C-f> scroll docs, <A-s> signature help.
      -- With the menu closed, <C-j>/<C-k> do nothing (no fallback, so a stray
      -- press never inserts a newline or starts Neovim's digraph input).
      -- Snippet placeholders jump with <A-n>/<A-p>, never with <Tab>.
      keymap = {
        preset = 'super-tab',
        ['<Tab>'] = { 'select_and_accept', 'fallback' },
        ['<S-Tab>'] = false,
        ['<C-j>'] = { 'select_next' },
        ['<C-k>'] = { 'select_prev' },
        ['<A-s>'] = { 'show_signature', 'hide_signature' },
        ['<A-n>'] = { 'snippet_forward' },
        ['<A-p>'] = { 'snippet_backward' },
      },
      -- Signature help pops up after ( and , in insert mode; <A-s> toggles it
      -- (same key in normal mode, see lspconfig.lua).
      signature = { enabled = true, window = { border = 'rounded' } },
      sources = {
        default = { 'lsp', 'snippets', 'buffer', 'path' },
        providers = {
          buffer = { min_keyword_length = 2 },
        },
      },
      cmdline = {
        -- Tab / S-Tab cycle, <C-y> accept, <C-e> cancel, <CR> runs the command.
        keymap = { preset = 'cmdline' },
        completion = { menu = { auto_show = true } },
      },
    },
  },
}
