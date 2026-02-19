return
{
 "mason-org/mason-lspconfig.nvim",
 opts = {
	 ensure_installed = {
		 "lua_ls",
		 "html",
		 "pyright",
		 "bacon_ls",
		 "eslint",
		 "cssls",
	 }
 },
 dependencies = {
	 {
		"mason-org/mason.nvim",
		opts = {}
	 }
	 ,
	 "neovim/nvim-lspconfig"
 }
}
