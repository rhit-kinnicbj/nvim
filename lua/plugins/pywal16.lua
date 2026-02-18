return
{
	'uZer/pywal16.nvim',
	config = function()
		require("pywal16").setup {}
		
		vim.cmd.colorscheme("pywal16")
		end
}
