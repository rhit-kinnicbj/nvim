--[[
-- VIM Key Notation Reference
-- notation        meaning             equivalent  decimal value(s)
-----------------------------------------------------------------------
<Nul>           zero                    CTRL-@    0 (stored as 10) <Nul>
<BS>            backspace               CTRL-H    8     backspace
<Tab>           tab                     CTRL-I    9     tab Tab
                                                        linefeed
<NL>            linefeed                CTRL-J   10 (used for <Nul>)
<FF>            formfeed                CTRL-L   12     formfeed
<CR>            carriage return         CTRL-M   13     carriage-return
<Return>        same as <CR>                            <Return>
<Enter>         same as <CR>                            <Enter>
<Esc>           escape                  CTRL-[   27     escape <Esc>
<Space>         space                            32     space
<lt>            less-than               <        60     <lt>
<Bslash>        backslash               \        92     backslash <Bslash>
<Bar>           vertical bar            |       124     <Bar>
<Del>           delete                          127
<CSI>           command sequence intro  ALT-Esc 155     <CSI>
<xCSI>          CSI when typed in the GUI               <xCSI>

<EOL>           end-of-line (can be <CR>, <LF> or <CR><LF>,
                depends on system and 'fileformat')     <EOL>

<Up>            cursor-up                       cursor-up cursor_up
<Down>          cursor-down                     cursor-down cursor_down
<Left>          cursor-left                     cursor-left cursor_left
<Right>         cursor-right                    cursor-right cursor_right
 <S-Up>          shift-cursor-up
<S-Down>        shift-cursor-down
<S-Left>        shift-cursor-left
<S-Right>       shift-cursor-right
<C-Left>        control-cursor-left
<C-Right>       control-cursor-right
<F1> - <F12>    function keys 1 to 12           function_key function-key
<S-F1> - <S-F12> shift-function keys 1 to 12    <S-F1>
<Help>          help key
<Undo>          undo key
<Insert>        insert key
<Home>          home                            home
<End>           end                             end
<PageUp>        page-up                         page_up page-up
<PageDown>      page-down                       page_down page-down
<S-...>         shift-key                       shift <S-
<C-...>         control-key                     control ctrl <C-
<M-...>         alt-key or meta-key             meta alt <M-
<A-...>         same as <M-...>                 <A-
<D-...>         command-key (Macintosh only)    <D-
<t_xx>          key with "xx" entry in termcap
--]]

local function map(mode, key, cmd, description)
	local opts = {silent = true, noremap = true}
	if description then opts.description = description end
	vim.keymap.set(mode, key, cmd, opts)
end

-- Set Leader Key
map("", "<Space>", "<Nop>")
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- barbar buffers
map("n", "<S-l>", "<Cmd>BufferNext<CR>")
map("n", "<S-h>", "<Cmd>BufferPrevious<CR>")
map("n", "<S-A-l>", "<Cmd>BufferMoveNext<CR>")
map("n", "<S-A-h>", "<Cmd>BufferMovePrevious<CR>")

map("n", "<leader>q", "<Cmd>BufferClose<CR>")
map("n", "<leader>Q", "<Cmd>BufferClose!<CR>")
map("n", "<leader><C-Q>", ":qa<CR>")
map("n", "<leader>hq", "<Cmd>BufferCloseBuffersLeft<CR>")
map("n", "<leader>lq", "<Cmd>BufferCloseBuffersRight<CR>")
map("n", "<leader><A-q>", "<Cmd>BufferRestore<CR>")
map("n", "<leader>U", "::bufdo bd<CR>")

map("n", "<A-1>", "<Cmd>BufferGoto 1<CR>")
map("n", "<A-2>", "<Cmd>BufferGoto 2<CR>")
map("n", "<A-3>", "<Cmd>BufferGoto 3<CR>")
map("n", "<A-4>", "<Cmd>BufferGoto 4<CR>")
map("n", "<A-5>", "<Cmd>BufferGoto 5<CR>")
map("n", "<A-6>", "<Cmd>BufferGoto 6<CR>")
map("n", "<A-7>", "<Cmd>BufferGoto 7<CR>")
map("n", "<A-8>", "<Cmd>BufferGoto 8<CR>")
map("n", "<A-9>", "<Cmd>BufferGoto 9<CR>")
map("n", "<A-0>", "<Cmd>BufferLast<CR>")

-- window navigation
map("n", "<C-h>", "<C-w>h")
map("n", "<C-l>", "<C-w>l")
map("n", "<C-j>", "<C-w>j")
map("n", "<C-k>", "<C-w>k")
map("n", "<F5>", ":resize +2<CR>")
map("n", "<F6>", ":resize -2<CR>")
map("n", "<F7>", ":vertical resize +2<CR>")
map("n", "<F8>", ":vertical resize -2<CR>")

-- Tree
map("n", "<leader><Tab>", ":NvimTreeToggle<CR>")
map("n", "<S-<Tab>>", ":NvimTreeFocus<CR>")

-- FTerm
map("n","<leader>t", "<CMD>lua require('FTerm').toggle()<CR>")
map("t","<Esc>", "<CMD>lua require('FTerm').toggle()<CR>")


-- LSP -- help from https://github.com/josean-dev/dev-environment-files/blob/main/.config/nvim/lua/josean/lsp.lua
vim.api.nvim_create_autocmd("LspAttach", {
	group= vim.api.nvim_create_augroup("UserLspConfig", {}),
	callback = function(ev)
		local opts = { buffer = ev.buf, silent = true }

		opts.desc = "Go to declaration"
		vim.keymap.set("n", "gR", vim.lsp.buf.declaration, opts)

		opts.desc = "Go to definition"
		vim.keymap.set("n", "gR", vim.lsp.buf.definition, opts)

		opts.desc = "Show available code actions"
		vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts)

		opts.desc = "Show line diagnostics"
		vim.keymap.set("n", "<leader>d", vim.diagnostic.open_float, opts)

		opts.desc = "Show documentation under cursor"
		vim.keymap.set("n", "K", "vim.lsp.buf.hover, opts");

		opts.desc = "Go to next diagnostic"
		vim.keymap.set("n", "<leader>d", function() vim.diagnostic.jump({count = 1, float = true}) end, opts)

		opts.desc = "Go to previous diagnostic"
		vim.keymap.set("n", "<leader>d", function() vim.diagnostic.jump({count = -1, float = true}) end, opts)

		opts.desc = "Restart LSP"
		vim.keymap.set("n", "<leader>rs", ":LspRestart<CR>", opts)

		opts.desc = "Smart rename"
		vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts) -- smart rename
	end
})
-- misc
map("n", "<leader>w", ":w<CR>") --write
map("n", "<leader>cp", ":w ")  --write to new
map("n", "<leader>mv", ":!mv % ")  --move curent file
map("n", "<leader>r", ":source %<CR>") -- reload neovim config
map("n", "<leader>/", ":nohl<CR>") -- remove search highlights

-- from https://github.com/BreadOnPenguins/nvim/
map("n", "<leader>nn", function() --toggle relative vs absolute line numbers
	if vim.wo.relativenumber then
		vim.wo.relativenumber = false
		vim.wo.number = true
	else
		vim.wo.relativenumber = true
	end
end)
