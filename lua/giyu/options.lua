-- lua/giyu/options.lua
local o = vim.opt

o.termguicolors = true
o.number = true
o.relativenumber = true
o.signcolumn = "yes"
o.wrap = false
o.clipboard = "unnamedplus"  -- share system clipboard
o.expandtab = true
o.shiftwidth = 2
o.tabstop = 2
o.smartindent = true
o.scrolloff = 8
o.sidescrolloff = 8
o.updatetime = 200
o.timeoutlen = 400
o.completeopt = { "menu", "menuone", "noselect" } -- for nvim-cmp

