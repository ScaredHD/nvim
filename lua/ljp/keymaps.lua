-- Global keymaps. <leader> is set in options.lua before this runs.
-- vim.keymap.set is non-recursive by default, so `noremap` is never needed.
local map = vim.keymap.set

map({ 'n', 'x' }, '<Space>', '<Nop>')

-- Clear search highlight
map('n', '<Esc>', '<cmd>nohlsearch<cr><Esc>', { desc = 'Clear Search Highlight' })

-- Save / quit
map({ 'i', 'x', 'n', 's' }, '<C-s>', '<cmd>w<cr><Esc>', { desc = 'Save File' })
map('n', '<leader>qw', '<cmd>qa<cr>', { desc = 'Quit All' })
map('n', '<leader>qs', '<cmd>xa<cr>', { desc = 'Save and Quit All' })

-- Windows -------------------------------------------------------------------
map('n', '<C-h>', '<C-w>h', { desc = 'Go to Left Window' })
map('n', '<C-j>', '<C-w>j', { desc = 'Go to Lower Window' })
map('n', '<C-k>', '<C-w>k', { desc = 'Go to Upper Window' })
map('n', '<C-l>', '<C-w>l', { desc = 'Go to Right Window' })

map('n', '<leader>-', '<C-w>s', { desc = 'Split Below' })
map('n', '<leader>|', '<C-w>v', { desc = 'Split Right' })

map('n', '<C-Up>', '<cmd>resize +2<cr>', { desc = 'Increase Window Height' })
map('n', '<C-Down>', '<cmd>resize -2<cr>', { desc = 'Decrease Window Height' })
map('n', '<C-Left>', '<cmd>vertical resize -2<cr>', { desc = 'Decrease Window Width' })
map('n', '<C-Right>', '<cmd>vertical resize +2<cr>', { desc = 'Increase Window Width' })

-- <A-n>/<A-p> jump snippet placeholders in insert/select mode. Neovim treats an
-- unmapped <A-x> in normal mode as <Esc>x, so <A-p> would paste; make them no-ops.
-- Same for <A-s> (signature help, mapped per buffer on LspAttach): without an
-- LSP it would run `s` and delete a character.
map('n', '<A-n>', '<Nop>')
map('n', '<A-p>', '<Nop>')
map('n', '<A-s>', '<Nop>')

-- Buffers -------------------------------------------------------------------
-- [b ]b [B ]B are Neovim 0.11 defaults (bprevious/bnext/bfirst/blast)
map('n', '<A-,>', '<cmd>bprevious<cr>', { desc = 'Prev Buffer' })
map('n', '<A-.>', '<cmd>bnext<cr>', { desc = 'Next Buffer' })
map('n', 'gb', '<C-^>', { desc = 'Alternate Buffer' })
-- Snacks.bufdelete keeps the window layout instead of closing the window
map('n', '<leader>bd', function() Snacks.bufdelete() end, { desc = 'Delete Buffer' })
map('n', '<leader>bD', function() Snacks.bufdelete({ force = true }) end, { desc = 'Delete Buffer (Force)' })
map('n', '<leader>bo', function() Snacks.bufdelete.other() end, { desc = 'Delete Other Buffers' })

-- Tabs ----------------------------------------------------------------------
-- <A-1>..<A-9> jump to tab N (g<Tab> is the built-in "last accessed tab")
for i = 1, 9 do
  map('n', '<A-' .. i .. '>', function()
    if i <= vim.fn.tabpagenr('$') then vim.cmd.tabnext(i) end
  end, { desc = 'Tab ' .. i })
end
map('n', '<leader><tab><tab>', '<cmd>tab split<cr>', { desc = 'Current Buffer in New Tab' })
map('n', '<leader><tab>n', '<cmd>tabnew<cr>', { desc = 'New Empty Tab' })
map('n', '<leader><tab>d', '<cmd>tabclose<cr>', { desc = 'Close Tab' })
map('n', '<leader><tab>o', '<cmd>tabonly<cr>', { desc = 'Close Other Tabs' })
map('n', '<leader><tab>f', '<cmd>tabfirst<cr>', { desc = 'First Tab' })
map('n', '<leader><tab>l', '<cmd>tablast<cr>', { desc = 'Last Tab' })
map('n', '<leader><tab>]', '<cmd>tabnext<cr>', { desc = 'Next Tab' })
map('n', '<leader><tab>[', '<cmd>tabprevious<cr>', { desc = 'Prev Tab' })
map('n', '<leader><tab>>', '<cmd>tabmove +1<cr>', { desc = 'Move Tab Right' })
map('n', '<leader><tab><', '<cmd>tabmove -1<cr>', { desc = 'Move Tab Left' })

-- Motions -------------------------------------------------------------------
-- Move by display line unless a count is given
map({ 'n', 'x' }, 'j', "v:count == 0 ? 'gj' : 'j'", { expr = true, silent = true })
map({ 'n', 'x' }, 'k', "v:count == 0 ? 'gk' : 'k'", { expr = true, silent = true })
map({ 'n', 'x' }, '<Down>', "v:count == 0 ? 'gj' : 'j'", { expr = true, silent = true })
map({ 'n', 'x' }, '<Up>', "v:count == 0 ? 'gk' : 'k'", { expr = true, silent = true })

map({ 'n', 'x', 'o' }, 'H', '^', { desc = 'Line Start (non-blank)' })
map({ 'n', 'x', 'o' }, 'L', '$', { desc = 'Line End' })
map({ 'n', 'x', 'o' }, 'M', '%', { desc = 'Matching Bracket' })

-- Smart <Home>: first non-blank, press again for column 1.
local function smart_home_col()
  local first_nonblank = math.max(vim.fn.match(vim.fn.getline('.'), [[\S]]) + 1, 1)
  return vim.fn.col('.') == first_nonblank and 1 or first_nonblank
end
map({ 'n', 'x', 'o' }, '<Home>', function()
  return smart_home_col() == 1 and '0' or '^'
end, { expr = true, desc = 'Smart Home' })
-- In insert mode, <C-o> would briefly leave insert mode and fire InsertLeave,
-- refreshing LSP diagnostics mid-typing. <Cmd> moves the cursor in place.
local function insert_smart_home()
  -- In insert mode the cursor sits before byte `smart_home_col()`, and
  -- nvim_win_set_cursor() expects the byte before that (0 = line start).
  return ('<Cmd>lua vim.api.nvim_win_set_cursor(0, { %d, %d })<CR>'):format(
    vim.fn.line('.'), smart_home_col() - 1)
end
map('i', '<Home>', insert_smart_home, { expr = true, desc = 'Smart Home' })

-- Keep the cursor centred on big jumps and search results
map('n', '<C-u>', '<C-u>zz')
map('n', '<C-d>', '<C-d>zz')
map('n', 'n', 'nzzzv')
map('n', 'N', 'Nzzzv')

-- Editing -------------------------------------------------------------------
-- Move lines (count-aware in normal mode)
map('n', '<A-j>', "<cmd>execute 'move .+' . v:count1<cr>==", { desc = 'Move Line Down' })
map('n', '<A-k>', "<cmd>execute 'move .-' . (v:count1 + 1)<cr>==", { desc = 'Move Line Up' })
map('n', '<A-Down>', "<cmd>execute 'move .+' . v:count1<cr>==", { desc = 'Move Line Down' })
map('n', '<A-Up>', "<cmd>execute 'move .-' . (v:count1 + 1)<cr>==", { desc = 'Move Line Up' })
for _, lhs in ipairs({ '<A-j>', '<A-Down>', 'J' }) do
  map('x', lhs, ":<C-u>execute \"'<,'>move '>+\" . v:count1<cr>gv=gv", { desc = 'Move Selection Down', silent = true })
end
for _, lhs in ipairs({ '<A-k>', '<A-Up>', 'K' }) do
  map('x', lhs, ":<C-u>execute \"'<,'>move '<-\" . (v:count1 + 1)<cr>gv=gv", { desc = 'Move Selection Up', silent = true })
end

-- Duplicate line without touching any register (clipboard is synced with
-- unnamedplus, so a yy/p based version would overwrite the system clipboard)
local function duplicate_line(down)
  return function()
    local col = vim.fn.col('.')
    vim.cmd(down and 'copy .' or 'copy -1')
    vim.fn.cursor(0, col)
  end
end
map('n', '<A-S-Down>', duplicate_line(true), { desc = 'Duplicate Line Down' })
map('n', '<A-S-Up>', duplicate_line(false), { desc = 'Duplicate Line Up' })

-- Keep the selection after indenting
map('x', '<', '<gv')
map('x', '>', '>gv')

-- Paste over a selection without replacing the register with the old text
map('x', 'p', 'P', { desc = 'Paste (keep register)' })

-- Insert mode ---------------------------------------------------------------
map('i', '<A-j>', '<Down>')
map('i', '<A-k>', '<Up>')
map('i', '<A-h>', '<Left>')
map('i', '<A-l>', '<Right>')
map('i', '<A-o>', '<End>')
map('i', '<A-u>', insert_smart_home, { expr = true, desc = 'Smart Home' })

-- VS Code style new line below / above without leaving insert mode.
-- Needs the kitty keyboard protocol (e.g. Windows Terminal 1.25+) to tell
-- <C-CR> and <C-S-CR> apart from <CR>.
local function insert_new_line(above)
  return function()
    local row = vim.api.nvim_win_get_cursor(0)[1]
    local indent = vim.fn.getline('.'):match('^%s*') or ''
    local at = above and row - 1 or row
    vim.api.nvim_buf_set_lines(0, at, at, false, { indent })
    vim.api.nvim_win_set_cursor(0, { above and row or row + 1, #indent })
  end
end
vim.api.nvim_create_user_command('InsertNewLineBelow', insert_new_line(false), {})
vim.api.nvim_create_user_command('InsertNewLineAbove', insert_new_line(true), {})
map('i', '<C-CR>', '<C-g>u<Cmd>InsertNewLineBelow<CR>', { desc = 'New Line Below' })
map('i', '<C-S-CR>', '<C-g>u<Cmd>InsertNewLineAbove<CR>', { desc = 'New Line Above' })

-- Ctrl+Backspace deletes a word. Terminals with the kitty keyboard protocol
-- (e.g. Windows Terminal 1.25+) send <C-BS>; legacy ones send <C-h>.
map('i', '<C-BS>', '<C-g>u<C-w>')
map('i', '<C-h>', '<C-g>u<C-w>')

-- Undo break points, so `u` does not wipe out a whole insert session.
-- ( [ { are left out: nvim-autopairs maps them buffer-locally anyway.
map('i', '<C-u>', '<C-g>u<C-u>')
map('i', '<C-w>', '<C-g>u<C-w>')
for _, ch in ipairs({ ',', '.', ';', '?', '!' }) do
  map('i', ch, ch .. '<C-g>u')
end

-- Diagnostics ---------------------------------------------------------------
map('n', '<leader>d', '<C-w>d', { desc = 'Show Diagnostic', remap = true })

-- Toggles -------------------------------------------------------------------
local function notify_toggle(name, enabled)
  vim.notify(name .. (enabled and ' enabled' or ' disabled'), vim.log.levels.INFO)
end
map('n', '<leader>uh', function()
  local enabled = not vim.lsp.inlay_hint.is_enabled({ bufnr = 0 })
  vim.lsp.inlay_hint.enable(enabled, { bufnr = 0 })
  notify_toggle('Inlay hints', enabled)
end, { desc = 'Toggle Inlay Hints' })
map('n', '<leader>ud', function()
  local enabled = not vim.diagnostic.is_enabled()
  vim.diagnostic.enable(enabled)
  notify_toggle('Diagnostics', enabled)
end, { desc = 'Toggle Diagnostics' })
map('n', '<leader>uw', function()
  vim.wo.wrap = not vim.wo.wrap
  notify_toggle('Wrap', vim.wo.wrap)
end, { desc = 'Toggle Wrap' })

-- Misc ----------------------------------------------------------------------
map('n', '<leader>yp', function()
  local path = vim.fn.expand('%:.')
  vim.fn.setreg('+', path)
  vim.notify('Copied: ' .. path)
end, { desc = 'Copy Relative Path' })
map('n', '<leader>yP', function()
  local path = vim.fn.expand('%:p')
  vim.fn.setreg('+', path)
  vim.notify('Copied: ' .. path)
end, { desc = 'Copy Absolute Path' })

-- Bottom split terminal (inside the terminal, <C-/> hides it again)
-- Mapped in terminal mode too, otherwise the key is typed into the shell.
-- Some terminals send <C-_> instead of <C-/>, so both are bound.
-- jobstart() rejects the Store pwsh app-execution alias as "not executable",
-- so launch it through cmd.exe in that case. Snacks floats any terminal that
-- is given a command, so the position is set to bottom explicitly.
local toggle_term = function()
  local shell = vim.o.shell
  if vim.fn.executable(shell) == 1 then
    Snacks.terminal()
  else
    Snacks.terminal({ 'cmd.exe', '/c', shell }, { win = { position = 'bottom' } })
  end
end
map({ 'n', 't' }, '<C-/>', toggle_term, { desc = 'Toggle Terminal' })
map({ 'n', 't' }, '<C-_>', toggle_term, { desc = 'which_key_ignore' })
map('t', '<C-\\><C-\\>', '<C-\\><C-n>', { desc = 'Terminal: Normal Mode' })

-- Plugin managers
map('n', '<leader><leader>l', '<cmd>Lazy<cr>', { desc = 'Lazy' })
map('n', '<leader><leader>m', '<cmd>Mason<cr>', { desc = 'Mason' })
