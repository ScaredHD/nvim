-- This file is automatically loaded by plugins.core
vim.g.mapleader = ' '

local opt = vim.opt

opt.autowrite = true          -- Enable auto write
opt.clipboard = "unnamedplus" -- Sync with system clipboard
opt.confirm = true            -- Confirm to save changes before exiting modified buffer
opt.cursorline = true         -- Enable highlighting of the current line
opt.expandtab = true          -- Use spaces instead of tabs
opt.ignorecase = true         -- Ignore case
opt.inccommand = "nosplit"    -- preview incremental substitute
opt.laststatus = 3            -- global statusline
opt.list = false              -- Show some invisible characters (tabs...
opt.mouse = "a"               -- Enable mouse mode
opt.number = true             -- Print line number
opt.pumheight = 10            -- Maximum number of entries in a popup
opt.relativenumber = false    -- Relative line numbers
opt.scrolloff = 6             -- Lines of context
opt.shiftround = true         -- Round indent
opt.shiftwidth = 2            -- Size of an indent
opt.sidescrolloff = 8         -- Columns of context
opt.signcolumn = "yes"        -- Always show the signcolumn, otherwise it would shift the text each time
opt.smartcase = true          -- Don't ignore case with capitals
opt.smartindent = true        -- Insert indents automatically
opt.swapfile = false
opt.tabstop = 2               -- Number of spaces tabs count for
opt.termguicolors = true      -- True color support
opt.timeoutlen = 300
opt.undofile = true
opt.undolevels = 10000
opt.updatetime = 200      -- Save swap file and trigger CursorHold
opt.virtualedit = "block" -- Allow cursor to move where there is no text in visual block mode
opt.winminwidth = 5       -- Minimum window width
opt.foldenable = false    -- Do not fold on file open

vim.filetype.add({
  extension = {
    hlsl = "hlsl",
    hlsli = "hlsl",
    fx = "hlsl",
    fxh = "hlsl",
  },
})

-- Diagnostics (native, replaces tiny-inline-diagnostic)
vim.diagnostic.config({
  severity_sort = true,
  underline = true,
  update_in_insert = false,
  -- Only show the message inline for the line under the cursor
  virtual_text = { current_line = true, spacing = 2, source = 'if_many' },
  float = { border = 'rounded', source = 'if_many' },
  signs = {
    text = {
      [vim.diagnostic.severity.ERROR] = 'E',
      [vim.diagnostic.severity.WARN] = 'W',
      [vim.diagnostic.severity.INFO] = 'I',
      [vim.diagnostic.severity.HINT] = 'H',
    },
  },
})

-- yank highlight
vim.cmd[[
augroup highlight_yank
autocmd!
au TextYankPost * silent! lua vim.highlight.on_yank({higroup="IncSearch", timeout=300})
augroup END
]]
