return {
  "rcarriga/nvim-notify",
  -- Pinned to 3.14 due to issue https://github.com/rcarriga/nvim-notify/issues/333
  version = "3.14.0",
  config = function()
    require("notify").setup {
      render = "wrapped-compact",
      max_width = 40,
      timeout = 40
    }
    vim.notify = require("notify")
  end,
}
