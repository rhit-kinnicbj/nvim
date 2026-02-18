local options = {
	number = true,

	-- indents and spacing
	smarttab = true,
	cindent = true,
	autoindent = true,
	tabstop = 4, --visual width of tab
	shiftwidth = 4,

	wrap = false
}


for k, v in pairs(options) do
	vim.opt[k] = v
end

