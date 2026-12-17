return {
  'saghen/blink.cmp',
  version = '*', -- Use a release tag to download pre-built binaries
  dependencies = 'rafamadriz/friendly-snippets',

  opts = {
    -- 'default' sets up keymaps for mappings like <C-space>, <Tab>, <CR>
    keymap = { preset = 'default' },

    appearance = {
      nerd_font_variant = 'mono'
    },

    -- Alpine/musl has no prebuilt Rust fuzzy-matcher binary; the pure
    -- Lua implementation needs no binary at all (slightly slower).
    fuzzy = { implementation = 'lua' },

    -- Sources configuration tells blink where to fetch completion items
    sources = {
      default = { 'lsp', 'path', 'snippets', 'buffer' },
    },
  },
}
