-- lua/plugins/nightfox.lua

return {
  'EdenEast/nightfox.nvim',
      config = function()
        require("nightfox").setup({
            options = {
                -- Set options for the theme here, such as transparent backgrounds, terminal colors, etc.
		transparent = false,     -- Disable setting background
                terminal_colors = true,  -- Enable terminal colors
                styles = {
                    comments = "italic",
                    keywords = "bold",
                    functions = "italic,bold",
                    variables = "bold",
                },
            }
        })
        vim.cmd("colorscheme carbonfox")  -- Set the colorscheme to nightfox
    end
}
