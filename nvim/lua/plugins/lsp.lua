return {
  'neovim/nvim-lspconfig',
  config = function()
    -- Only enable a server when its binary is actually installed
    -- (see Dockerfile: apk gopls/lua-language-server/rust-analyzer,
    -- npm pyright/bash-language-server, gem ruby-lsp).
    local servers = {
      gopls = { bin = 'gopls' },
      lua_ls = {
        bin = 'lua-language-server',
        settings = { Lua = { diagnostics = { globals = { 'vim' } } } },
      },
      rust_analyzer = {
        bin = 'rust-analyzer',
        settings = {
          ['rust-analyzer'] = {
            checkOnSave = true,
            check = { command = 'clippy' }, -- Use clippy lints on save
            cargo = { buildScripts = { enable = true } },
            procMacro = { enable = true },
            imports = { granularity = 'group', prefix = 'self' },
          },
        },
      },
      pyright = { bin = 'pyright-langserver' },
      bashls = { bin = 'bash-language-server' },
      ruby_lsp = { bin = 'ruby-lsp' },
    }

    for name, cfg in pairs(servers) do
      if vim.fn.executable(cfg.bin) == 1 then
        if cfg.settings then
          vim.lsp.config(name, { settings = cfg.settings })
        end
        vim.lsp.enable(name)
      end
    end

    -- Buffer-local LSP mappings, only when an LSP attaches
    vim.api.nvim_create_autocmd('LspAttach', {
      group = vim.api.nvim_create_augroup('lsp-keymaps', { clear = true }),
      callback = function(args)
        local bufopts = { noremap = true, silent = true, buffer = args.buf }
        vim.keymap.set('n', 'gd', vim.lsp.buf.definition, bufopts)
        vim.keymap.set('n', 'K', vim.lsp.buf.hover, bufopts)
        vim.keymap.set('n', '<leader>rn', vim.lsp.buf.rename, bufopts)
        vim.keymap.set('n', '<leader>ca', vim.lsp.buf.code_action, bufopts)
      end,
    })
  end
}
