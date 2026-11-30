-- Editor options. Loaded first from init.lua, before lazy.nvim.
-- Defaults that Neovim 0.10+ already provides (termguicolors, hlsearch, ...)
-- are left out on purpose; see `:h vim_diff`.

-- Leaders must be set before lazy.nvim loads any plugin mapping
vim.g.mapleader = ' '
vim.g.maplocalleader = '\\'

-- Unused remote-plugin providers: skipping them speeds up startup
-- (probing anaconda's Python is slow on Windows) and quiets :checkhealth
vim.g.loaded_python3_provider = 0
vim.g.loaded_node_provider = 0
vim.g.loaded_perl_provider = 0
vim.g.loaded_ruby_provider = 0

local opt = vim.opt

-- General
opt.autowrite = true          -- Auto write before :make, :next, ...
opt.confirm = true            -- Ask to save instead of failing on :q
opt.mouse = 'a'
opt.swapfile = false
opt.undofile = true
opt.undolevels = 10000
opt.updatetime = 200          -- CursorHold delay (LSP document highlight)
opt.timeoutlen = 300          -- which-key pops up after this
opt.virtualedit = 'block'     -- Free cursor in visual block mode
opt.jumpoptions = 'view'      -- <C-o>/<C-i> restore the view, not only the line

-- Setting the clipboard can take a while on Windows; do it after startup
vim.schedule(function()
  opt.clipboard = 'unnamedplus'
end)

-- Files and encodings
-- Try GB18030 before latin1 so legacy GBK sources (common in MSVC projects
-- with Chinese comments) are read correctly. UTF-8 with BOM is kept as is.
opt.fileencodings = { 'ucs-bom', 'utf-8', 'gb18030', 'latin1' }
-- New files use LF; existing CRLF files keep their line endings
opt.fileformats = { 'unix', 'dos' }

-- UI
opt.number = true
opt.relativenumber = false
opt.cursorline = true
opt.signcolumn = 'yes'        -- Keep the sign column so text does not shift
opt.laststatus = 3            -- Global statusline
opt.showmode = false          -- Mode is shown by lualine
opt.ruler = false
opt.pumheight = 10
opt.winminwidth = 5
opt.scrolloff = 6
opt.sidescrolloff = 8
opt.smoothscroll = true
opt.wrap = false              -- Code reads better unwrapped; toggle per buffer
opt.linebreak = true          -- ...and when wrapped, break at word boundaries
opt.breakindent = true
opt.list = false
opt.listchars = { tab = '» ', trail = '·', nbsp = '␣' }
opt.fillchars = { eob = ' ', fold = ' ', foldsep = ' ', diff = '╱' }
opt.shortmess:append({ W = true, I = true, c = true, C = true })

-- Windows / splits
opt.splitright = true
opt.splitbelow = true
opt.splitkeep = 'screen'      -- Opening quickfix etc. does not scroll the text

-- Indentation
-- Global default is 2; C/C++/HLSL use 4 (see autocmds.lua). A project's
-- .editorconfig overrides both (built-in, enabled by default).
opt.expandtab = true
opt.shiftwidth = 2
opt.tabstop = 2
opt.shiftround = true
opt.smartindent = true

-- Search
opt.ignorecase = true
opt.smartcase = true
opt.inccommand = 'split'      -- Preview :s matches that are off screen too
-- Neovim's default is `rg --vimgrep -uu`, which also searches ignored files
-- (build dirs, third-party trees). Respect .gitignore instead.
if vim.fn.executable('rg') == 1 then
  opt.grepprg = 'rg --vimgrep --smart-case'
  opt.grepformat = '%f:%l:%c:%m'
end

-- Folding: treesitter based, nothing folded on open (zc / zM to fold)
opt.foldmethod = 'expr'
opt.foldexpr = 'v:lua.vim.treesitter.foldexpr()'
opt.foldtext = ''             -- Show the folded line with its highlighting
opt.foldlevel = 99
opt.foldlevelstart = 99

-- Spelling (off by default; enabled for prose filetypes in autocmds.lua)
opt.spelllang = { 'en', 'cjk' } -- Do not flag CJK text
opt.spelloptions = 'camel'      -- Check camelCase words part by part

-- Shell: PowerShell 7 on Windows (`:h shell-powershell`), so :!, :make and
-- :terminal use pwsh with UTF-8 output and a correct exit code.
local function find_pwsh()
  if vim.fn.executable('pwsh') == 1 then
    return 'pwsh'
  end
  -- The Microsoft Store install is only an app-execution alias, which
  -- executable() cannot see, but launching it by full path works
  local alias = vim.fs.joinpath(vim.env.LOCALAPPDATA or '', 'Microsoft', 'WindowsApps', 'pwsh.exe')
  if vim.uv.fs_lstat(alias) then
    return alias
  end
end

local pwsh = vim.fn.has('win32') == 1 and find_pwsh()
if pwsh then
  opt.shell = pwsh
  opt.shellcmdflag = '-NoLogo -NoProfile -NonInteractive -ExecutionPolicy RemoteSigned -Command '
    .. "[Console]::InputEncoding=[Console]::OutputEncoding=[System.Text.UTF8Encoding]::new();"
    .. "$PSDefaultParameterValues['Out-File:Encoding']='utf8';"
    .. "$PSStyle.OutputRendering='plaintext';"
    .. 'Remove-Alias -Force -ErrorAction SilentlyContinue tee;'
  opt.shellredir = '2>&1 | %%{ "$_" } | Out-File %s; exit $LastExitCode'
  opt.shellpipe = '2>&1 | %%{ "$_" } | tee %s; exit $LastExitCode'
  opt.shellquote = ''
  opt.shellxquote = ''
end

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
