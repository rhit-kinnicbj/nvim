return
{
    'romgrk/barbar.nvim',
    dependencies = { 
	    'lewis6991/gitsigns.nvim', -- OPTIONAL: for git status
	    'nvim-tree/nvim-web-devicons', -- OPTIONAL: for file icons
    },
    init = function() vim.g.barbar_auto_setup = false end, 
    opts = {
	-- lazy.nvim will automatically call setup for you. put your options here,
	-- anything missing will use the default: animation = true, insert_at_start
	-- = true, …etc.
	highlight_visible=true,
	sidebar_filetypes= {
		NvimTree = {
			text = '',
			align='left'
		},
		align = 'right',
	},
	icons = {
		separator = { left = '', right = ''},
		separator_at_end = false,
		buffer_index = true,
	}

    },
    version = '^1.0.0', 
    enabled=true
}
