local function my_on_attach(bufnr)
	local api = require "nvim-tree.api"
	local function opts(desc)
      return { desc = "nvim-tree: " .. desc, buffer = bufnr, noremap = true, silent = true, nowait = true }
    end
	api.map.on_attach.default(bufnr)

	vim.keymap.set("n", "<C-[>", api.tree.change_root_to_parent, opts("CD Parent"))
	vim.keymap.set("n", "l", api.node.open.edit, opts("Open"))
	vim.keymap.set("n", "h", api.node.navigate.parent_close, opts("Close Directory"))
end

return
{
	"nvim-tree/nvim-tree.lua",
	config = function()
		require("nvim-tree").setup({
			on_attach=my_on_attach,
			sync_root_with_cwd = true,
			-- hijack_cursor = true,
			renderer = {
				add_trailing = true,
				indent_markers = {
					enable = true
				}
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

