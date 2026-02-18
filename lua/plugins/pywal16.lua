return
{
	'rhit-kinnicb/pywal16.nvim',
	config = function()
		vim.cmd.colorscheme("pywal16")
		colors = require('pywal16.core').get_colors()
	end
}
