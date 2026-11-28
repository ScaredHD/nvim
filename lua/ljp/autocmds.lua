-- Autocommands (mostly borrowed from LazyVim's config/autocmds.lua)

local function augroup(name)
  return vim.api.nvim_create_augroup('ljp-' .. name, { clear = true })
end
local autocmd = vim.api.nvim_create_autocmd

-- Highlight on yank
autocmd('TextYankPost', {
  group = augroup('highlight-yank'),
  callback = function()
    vim.hl.on_yank({ higroup = 'IncSearch', timeout = 300 })
  end,
})

-- Reload files changed outside Neovim (builds, code generators, git checkout)
autocmd({ 'FocusGained', 'TermClose', 'TermLeave' }, {
  group = augroup('checktime'),
  callback = function()
    if vim.o.buftype ~= 'nofile' then
      vim.cmd('checktime')
    end
  end,
})

-- Keep splits equal when the terminal window is resized
autocmd('VimResized', {
  group = augroup('resize-splits'),
  callback = function()
    local current_tab = vim.fn.tabpagenr()
    vim.cmd('tabdo wincmd =')
    vim.cmd('tabnext ' .. current_tab)
  end,
})

-- Jump to the last cursor position when reopening a file
autocmd('BufReadPost', {
  group = augroup('last-loc'),
  callback = function(event)
    local buf = event.buf
    if vim.tbl_contains({ 'gitcommit' }, vim.bo[buf].filetype) or vim.b[buf].ljp_last_loc then
      return
    end
    vim.b[buf].ljp_last_loc = true
    local mark = vim.api.nvim_buf_get_mark(buf, '"')
    local lcount = vim.api.nvim_buf_line_count(buf)
    if mark[1] > 0 and mark[1] <= lcount then
      pcall(vim.api.nvim_win_set_cursor, 0, mark)
    end
  end,
})

-- Close helper windows with q
autocmd('FileType', {
  group = augroup('close-with-q'),
  pattern = { 'help', 'qf', 'checkhealth', 'lspinfo', 'notify', 'man', 'startuptime', 'gitsigns-blame' },
  callback = function(event)
    vim.bo[event.buf].buflisted = false
    vim.keymap.set('n', 'q', '<cmd>close<cr>', { buffer = event.buf, silent = true, desc = 'Close Window' })
  end,
})

-- Wrap and spell-check prose
autocmd('FileType', {
  group = augroup('prose'),
  pattern = { 'markdown', 'text', 'gitcommit' },
  callback = function()
    vim.opt_local.wrap = true
    vim.opt_local.spell = true
  end,
})

-- Do not continue comments when pressing o / O (ftplugins re-add the flag)
autocmd('FileType', {
  group = augroup('formatoptions'),
  callback = function()
    vim.opt_local.formatoptions:remove('o')
  end,
})

-- C/C++/HLSL: 4-space indent and cindent (treesitter indent is skipped for
-- these in plugins/treesitter.lua; it mis-indents macros, templates, lambdas).
-- .editorconfig still wins, since it is applied after FileType.
autocmd('FileType', {
  group = augroup('c-family'),
  pattern = { 'c', 'cpp', 'hlsl' },
  callback = function()
    vim.opt_local.shiftwidth = 4
    vim.opt_local.tabstop = 4
    vim.opt_local.cindent = true
  end,
})

-- Create missing parent directories on save
autocmd('BufWritePre', {
  group = augroup('auto-create-dir'),
  callback = function(event)
    if event.match:match('^%w%w+:[\\/][\\/]') then
      return -- URLs such as oil:// or fugitive://
    end
    local file = vim.uv.fs_realpath(event.match) or event.match
    vim.fn.mkdir(vim.fn.fnamemodify(file, ':p:h'), 'p')
  end,
})
