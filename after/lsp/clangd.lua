-- Overrides on top of nvim-lspconfig's lsp/clangd.lua (filetypes,
-- root_markers and the :LspClangd* commands come from there).
-- Do not set on_attach here: it would replace lspconfig's, which creates
-- :LspClangdSwitchSourceHeader.
return {
  cmd = {
    'clangd',
    '--background-index',          -- index the whole project in the background
    '--clang-tidy',                -- run clang-tidy checks (reads .clang-tidy)
    '--header-insertion=iwyu',     -- auto-insert #include on completion
    '--completion-style=detailed', -- one completion item per overload
    '--function-arg-placeholders=false', -- complete `foo(|)` instead of `foo(int a, int b)`
    '--pch-storage=memory',
    '-j=12',
    '--log=error',                 -- clangd's info log floods lsp.log otherwise
  },
  init_options = {
    -- Used for files that are not in compile_commands.json
    fallbackFlags = { '-std=c++20' },
  },
}
