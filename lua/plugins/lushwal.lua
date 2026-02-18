return
{
	"oncomouse/lushwal.nvim",
	cmd = { "LushwalCompile" },
	dependencies = {
		{ "rktjmp/lush.nvim" },
		{ "rktjmp/shipwright.nvim" },
	},
	lazy = false,
	config = function()
		vim.g.lushwal_configuration = {
			transparent_background=true,
			addons = {
				which_key_nvim = true,
				barbar = true,
				lualine = true,
				bufferline_nvim = true,
			}
		}
	end,
	enabled=false
}
