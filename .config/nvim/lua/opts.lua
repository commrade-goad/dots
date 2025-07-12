local opt = vim.opt
local cmd = vim.api.nvim_command
local g = vim.g

-- o.clipboard = 'unnamedplus' -- to use system clipboard
-- opt.colorcolumn="80" -- useless vertical cursor line
-- opt.laststatus = 3 -- make it only 1 bar
opt.guicursor = "n-v-c-i-ci-ve-sm:block,r-cr-o:hor20"

cmd('filetype plugin on')
cmd("colorscheme gruvbox")

g.background = "dark"
g.editorconfig = true
g.netrw_liststyle = 0
g.netrw_banner = 0
g.netrw_sizestyle= "h"
g.netrw_winsize = 50 -- for `o` and `v` to open split
g.netrw_localcopydircmd = "cp -r"
g.netrw_localrmdir = "rm -r"
g.netrw_keepdir = 1
g.zig_fmt_autosave = 0

opt.showmode = true
opt.completeopt = 'noinsert,menuone,noselect'
opt.ignorecase = true
opt.cursorline = true
opt.hidden = true
opt.splitbelow = true
opt.splitright = true
opt.title = false
opt.ttimeoutlen = 50
opt.wildmenu = false -- the selection menu that uselss
opt.inccommand = '' -- 'split' is expensive
opt.tabstop = 4
opt.softtabstop = 4
opt.shiftwidth = 4
opt.expandtab = true
opt.smartindent = true
opt.wrap = false
opt.hlsearch = true
opt.incsearch = false
opt.updatetime = 250
opt.swapfile = false
opt.laststatus = 2
opt.termguicolors = true
opt.number = true
opt.rnu = true
opt.timeoutlen = 500 -- timeout for bindings
opt.scrolloff = 8
opt.sidescrolloff = 8

opt.smartcase = true -- new
opt.iskeyword:append("-") -- new
opt.path:append("**") -- new : include subdir?
