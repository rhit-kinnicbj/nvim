local function my_on_attach(bufnr)
	local api = require "nvim-tree.api"
	local function opts(desc)
      return { desc = "nvim-tree: " .. desc, buffer = bufnr, noremap = true, silent = true, nowait = true }
    end
	api.map.on_attach.default(bufnr)

	vim.keymap.set("n", "<C-[>", api.tree.change_root_to_parent, opts("CD Parent"))
end

return
{
	"nvim-tree/nvim-tree.lua",
	config = function()
		require("nvim-tree").setup({
			on_attach=my_on_attach,
			sync_root_with_cwd = true,
			renderer = {
				add_trailing = true,
			},
		})
	end,
    cmd = {
		'NvimTreeOpen',
		'NvimTreeClose',
		'NvimTreeToggle',
		'NvimTreeFocus',
		'NvimTreeRefresh',
		'NvimTreeFindFile',
		'NvimTreeFindFileToggle',
		'NvimTreeClipboard',
		'NvimTreeResize',
		'NvimTreeCollapse',
		'NvimTreeCollapseKeepBuffers',
		'NvimTreeHiTest',
	},
}

