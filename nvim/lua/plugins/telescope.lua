return {
    'nvim-telescope/telescope.nvim',
      dependencies = {
	      'nvim-lua/plenary.nvim',
	      'nvim-treesitter/nvim-treesitter',
	      { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' },
	      'nvim-telescope/telescope-live-grep-args.nvim'
      },
      config = function()
	      require('telescope').setup{
	        extensions = {
	          fzf = {
	            fuzzy = true,
	            override_generic_sorter = true,
	            override_file_sorter = true,
	            case_mode = 'smart_case',
	          },
	        },
	      }
	      pcall(require('telescope').load_extension, 'fzf')
	      pcall(require('telescope').load_extension, 'live_grep_args')

	      local builtin = require('telescope.builtin')
	      vim.keymap.set('n', '<leader>ff', builtin.find_files, { desc = 'Find files' })
	      vim.keymap.set('n', '<leader>fg', builtin.live_grep, { desc = 'Live grep' })
	      vim.keymap.set('n', '<leader>fb', builtin.buffers, { desc = 'Buffers' })
	      vim.keymap.set('n', '<leader>fh', builtin.help_tags, { desc = 'Help tags' })

	      local ok, lga = pcall(require('telescope').extensions.live_grep_args)
	      if ok then
	        vim.keymap.set('n', '<leader>fw', lga.live_grep_args, { desc = 'Live grep (args)' })
	      end
      end
}
