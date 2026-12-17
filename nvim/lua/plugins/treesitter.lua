-- Treesitter (main branch: Neovim >= 0.12, needs a C compiler and
-- tree-sitter-cli >= 0.26.1, both in the Alpine image).
-- Parsers are installed asynchronously on normal startup; the Docker
-- build runs once with TREESITTER_SYNC_INSTALL=1 to wait for them.
local parsers = {
  "bash", "c", "go", "json", "lua", "markdown", "markdown_inline",
  "python", "ruby", "rust", "sql", "toml", "vim", "vimdoc", "yaml",
}
-- Docker build installs one parser per nvim run (parallel compiles
-- time out tree-sitter-cli's build lock): TREESITTER_PARSERS=a,b,c
if vim.env.TREESITTER_PARSERS then
  parsers = vim.split(vim.env.TREESITTER_PARSERS, ',', { trimempty = true })
end

return {
  'nvim-treesitter/nvim-treesitter',
  branch = 'main',
  lazy = false,
  build = ':TSUpdate',
  config = function()
    require('nvim-treesitter').setup {
      install_dir = vim.fn.stdpath('data') .. '/site',
    }
    local task = require('nvim-treesitter').install(parsers)
    if vim.env.TREESITTER_SYNC_INSTALL == '1' then
      task:wait(600000) -- up to 10 minutes during the Docker build
    end
  end,
}
