-- LSP entry point.
--
-- nvim-lspconfig only ships default server configs (its lsp/*.lua files:
-- cmd, filetypes, root_markers). Per-server overrides live in
-- <config>/after/lsp/<server>.lua and are picked up by Neovim automatically.
--
-- To add a server: install it (:Mason), add its name to `servers` below,
-- and create after/lsp/<name>.lua only if the defaults need changing.
local servers = { 'clangd', 'lua_ls', 'pyright', 'slangd', 'neocmake' }

return {
  'neovim/nvim-lspconfig',
  -- BufReadPre fires before FileType, so the first opened file still attaches.
  event = { 'BufReadPre', 'BufNewFile' },
  dependencies = {
    'williamboman/mason.nvim', -- must put mason/bin on PATH before servers start
    'saghen/blink.cmp',
  },
  config = function()
    -- Shared by every server
    vim.lsp.config('*', {
      capabilities = require('blink.cmp').get_lsp_capabilities(),
    })

    vim.api.nvim_create_autocmd('LspAttach', {
      group = vim.api.nvim_create_augroup('ljp-lsp-attach', { clear = true }),
      callback = function(ev)
        local client = vim.lsp.get_client_by_id(ev.data.client_id)
        local function map(lhs, rhs, desc, method, mode)
          if method and not (client and client:supports_method(method)) then
            return
          end
          vim.keymap.set(mode or 'n', lhs, rhs, { buffer = ev.buf, desc = desc })
        end

        -- Goto: Snacks pickers jump straight there on a single result and
        -- open a list when there are several.
        map('gd', function() Snacks.picker.lsp_definitions() end, 'LSP: Goto Definition', 'textDocument/definition')
        map('gD', function() Snacks.picker.lsp_declarations() end, 'LSP: Goto Declaration', 'textDocument/declaration')
        map('gR', function() Snacks.picker.lsp_references() end, 'LSP: References', 'textDocument/references')
        map('gi', function() Snacks.picker.lsp_implementations() end, 'LSP: Goto Implementation', 'textDocument/implementation')
        map('gt', function() Snacks.picker.lsp_type_definitions() end, 'LSP: Goto Type Definition', 'textDocument/typeDefinition')

        map('K', vim.lsp.buf.hover, 'LSP: Hover', 'textDocument/hover')
        -- <A-s> toggles signature help; insert mode uses blink.cmp's <A-s>
        -- (see completion.lua).
        map('<A-s>', function()
          local win = vim.b[ev.buf].lsp_floating_preview
          if win and vim.api.nvim_win_is_valid(win) and vim.w[win]['textDocument/signatureHelp'] then
            vim.api.nvim_win_close(win, true)
          else
            vim.lsp.buf.signature_help()
          end
        end, 'LSP: Toggle Signature Help', 'textDocument/signatureHelp')
        map('<leader>lr', vim.lsp.buf.rename, 'LSP: Rename', 'textDocument/rename')
        map('<leader>la', vim.lsp.buf.code_action, 'LSP: Code Action', 'textDocument/codeAction', { 'n', 'x' })
        map('<leader>lf', function() vim.lsp.buf.format({ async = true }) end, 'LSP: Format Buffer', 'textDocument/formatting')

        -- [d / ]d / [D / ]D are Neovim 0.11 defaults (vim.diagnostic.jump)
        map('<leader>ld', vim.diagnostic.open_float, 'Diagnostics: Float')
        map('<leader>ls', vim.diagnostic.setloclist, 'Diagnostics: Loclist')

        -- clangd: header <-> source (command provided by nvim-lspconfig)
        if client and client.name == 'clangd' then
          map('<leader>lh', '<cmd>LspClangdSwitchSourceHeader<cr>', 'LSP: Switch Header/Source')
        end
      end,
    })

    vim.lsp.enable(servers)
  end,
}
