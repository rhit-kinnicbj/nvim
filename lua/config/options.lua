local options = {
	number = true,
	showmode = false,
	cursorline = true,
	title = true,
	smoothscroll=true,
	laststatus=3, --Line between splits

	-- indents and spacing
	smarttab = true,
	cindent = true,
	autoindent = false,
	tabstop = 4, --visual width of tab
	shiftwidth = 4,

	wrap = false,
	linebreak = true,

	winborder = "single",

	--folding
	foldmethod = "expr",
	foldlevel = 99, --disable folding, lower #s enable
	foldexpr = "nvim_treesitter#foldexpr()",

	ignorecase =  true, -- search ignores case
	smartcase = true, -- dont ignore caps if caps are used 

	-- for auto-session
	sessionoptions = "blank,buffers,curdir,folds,help,tabpages,winsize,winpos,terminal,localoptions"
}


for k, v in pairs(options) do
	vim.opt[k] = v
end

