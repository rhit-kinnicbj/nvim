return {
	{
    'MeanderingProgrammer/treesitter-modules.nvim',
    dependencies = { 'nvim-treesitter/nvim-treesitter' },
    ---@module 'treesitter-modules'
    ---@type ts.mod.UserConfig
    opts = {},
	config = function()
		require('treesitter-modules').setup({
			ensure_installed = {
				'rust',
				'javascript',
				'markdown',
				'markdown_inline',
				'lua',
				'python',
				'json',
				'bash',
				'css',
				'javascript',
				'html'
			},
			highlight = { enable = true },
		})
	end
}
}
