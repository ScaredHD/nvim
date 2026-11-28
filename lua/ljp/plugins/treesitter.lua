-- nvim-treesitter `main` branch (the `master` branch is archived and breaks on
-- Neovim 0.12: its directives expect single nodes, 0.12 passes node lists).
--
-- `main` only installs parsers and queries; highlighting / indent are turned
-- on per buffer below. Installing parsers needs the tree-sitter CLI (Mason
-- package `tree-sitter-cli`) and a C compiler (MSVC is found automatically).
local parsers = {
  'c', 'cpp', 'hlsl', 'cmake',
  'lua', 'python', 'json', 'html', 'javascript',
  'markdown', 'markdown_inline', -- LSP hover / docs windows
  'vim', 'vimdoc', 'query',
}

return {
  'nvim-treesitter/nvim-treesitter',
  branch = 'main',
  lazy = false, -- main does not support lazy-loading
  build = ':TSUpdate',
  dependencies = { 'williamboman/mason.nvim' }, -- puts tree-sitter CLI on PATH
  config = function()
    local ts = require('nvim-treesitter')
    ts.setup()          -- parsers go to stdpath('data')/site
    ts.install(parsers) -- async; already-installed parsers are skipped

    vim.api.nvim_create_autocmd('FileType', {
      group = vim.api.nvim_create_augroup('ljp-treesitter', { clear = true }),
      callback = function(args)
        -- Fails quietly for filetypes without an installed parser
        if not pcall(vim.treesitter.start, args.buf) then
          return
        end
        -- C-family keeps cindent (set in autocmds.lua): treesitter indent
        -- mis-indents macros, templates and lambdas
        if vim.tbl_contains({ 'c', 'cpp', 'hlsl' }, vim.bo[args.buf].filetype) then
          return
        end
        vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
      end,
    })
  end,
}
