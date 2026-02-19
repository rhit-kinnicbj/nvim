-- close nvim-tree if it's last buffer open
-- from https://github.com/BreadOnPenguins/nvim
vim.api.nvim_create_autocmd(
	"BufEnter", {
		pattern = "*",
		callback = function()
			if #vim.api.nvim_list_bufs() == 1 and vim.bo.filetype == "NvimTree" then
				vim.cmd("quit")
			end
		end,
	}
)

-- autocmds
vim.api.nvim_create_autocmd('BufWinEnter', {
  pattern = { '*.md' },
  callback = function()
	  vim.opt.textwidth = 80
	  vim.opt.autoindent = true
  end,
})

vim.api.nvim_create_autocmd({ 'BufWinLeave' }, {
  pattern = { '*.md' },
  callback = function()
   vim.opt.textwidth = 0
  end,
})
