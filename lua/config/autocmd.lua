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

-- Enabling Options Within Markdown Files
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


-- Hiding the Cursor within NvimTree
-- From https://github.com/nvim-tree/nvim-tree.lua/discussions/3191
vim.api.nvim_create_autocmd({ "WinEnter", "BufWinEnter" }, {
      callback = function(data)
        local tree_api = require("nvim-tree.api")
        local hl = vim.api.nvim_get_hl(0, { name = "Cursor", link = false })
        if tree_api.tree.is_tree_buf(data.buf) then
          vim.api.nvim_set_hl(0, "Cursor", { blend = 100, fg = hl.fg, bg = hl.bg })
          vim.opt_local.guicursor:append("a:Cursor/lCursor")
        else
          vim.api.nvim_set_hl(0, "Cursor", { blend = 0, fg = hl.fg, bg = hl.bg })
          vim.opt_local.guicursor:remove("a:Cursor/lCursor")
        end
      end,
})
