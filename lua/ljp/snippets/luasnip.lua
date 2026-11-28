return {
  {
    "L3MON4D3/LuaSnip",
    version = "v2.*",
    config = function()
      -- End a snippet once the cursor leaves it or its text is deleted, so
      -- <A-n>/<A-p> cannot jump back into an old snippet far away.
      require('luasnip').setup({
        -- Reaching $0 does not end the snippet, so <A-p> can still go back;
        -- <A-n> at $0 simply does nothing.
        exit_roots = false,
        region_check_events = 'CursorMoved,InsertEnter',
        delete_check_events = 'TextChanged',
      })
      require 'ljp.snippets.languages.cpp'
    end
  }
}
