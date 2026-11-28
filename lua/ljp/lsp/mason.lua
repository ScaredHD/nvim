-- Mason: downloads language servers / tools into nvim-data/mason.
-- setup() puts nvim-data/mason/bin on PATH, which is how the servers in
-- after/lsp/ are found, so `opts` must be present (lazy only calls setup()
-- when `opts` or `config` is given).
return {
  'williamboman/mason.nvim', -- now lives at mason-org/mason.nvim; GitHub redirects
  cmd = 'Mason',
  opts = {},
}
