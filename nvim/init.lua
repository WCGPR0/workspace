-- Bootstrap lazy.nvim, LazyVim and your plugins
require("config.lazy")

-- Editor settings (formerly ~/.vimrc; this config is the single source of truth)
local opt = vim.opt
opt.number = true
opt.relativenumber = true
opt.cursorline = true
opt.scrolloff = 3
opt.colorcolumn = "80,120"
opt.ignorecase = true
opt.smartcase = true
opt.autoindent = true
opt.expandtab = true
opt.tabstop = 2
opt.shiftwidth = 2
opt.history = 10000
opt.backup = false
opt.writebackup = false
opt.undofile = true
opt.termguicolors = true
opt.spelllang = "en_us"

-- %% in command mode expands to the current file's directory
vim.keymap.set('c', '%%', function() return vim.fn.expand('%:h') .. '/' end, { expr = true })

-- Register shortcuts
vim.fn.setreg('b', "require 'pry'; binding.pry")

-- vimcool auto nohlsearch adaptation
vim.api.nvim_create_autocmd('CursorMoved', {
  group = vim.api.nvim_create_augroup('auto-hlsearch', { clear = true }),
  callback = function ()
    if vim.v.hlsearch == 1 and vim.fn.searchcount().exact_match == 0 then
      vim.schedule(function () vim.cmd.nohlsearch() end)
    end
  end
})

-- Spellcheck prose filetypes only (not code)
vim.api.nvim_create_autocmd('FileType', {
  group = vim.api.nvim_create_augroup('prose-spell', { clear = true }),
  pattern = { 'markdown', 'text' },
  callback = function () vim.opt_local.spell = true end,
})

-- Treesitter highlighting where a parser is available (nvim-treesitter main branch)
vim.api.nvim_create_autocmd('FileType', {
  group = vim.api.nvim_create_augroup('treesitter-highlight', { clear = true }),
  callback = function () pcall(vim.treesitter.start) end,
})

vim.keymap.set('n', '<leader>e', vim.diagnostic.open_float, { desc = 'Show line error' })
vim.keymap.set('n', '[d', function() vim.diagnostic.jump({ count = -1, float = true }) end, { desc = 'Go to previous error' })
vim.keymap.set('n', ']d', function() vim.diagnostic.jump({ count = 1, float = true }) end, { desc = 'Go to next error' })
vim.keymap.set('n', '<leader>q', vim.diagnostic.setloclist, { desc = 'Open error list' })
