return {
  settings = {
    Lua = {
      runtime = { version = 'LuaJIT' },
      diagnostics = { globals = { 'vim', 'Snacks' } },
      workspace = {
        checkThirdParty = false,
        library = { vim.env.VIMRUNTIME }, -- completion / docs for the vim.* API
      },
      telemetry = { enable = false },
    },
  },
}
