require("config.lazy")

vim.g.mapleader = " "

-- require("kanagawa").load("wave")
-- require("kanagawa").load("dragon")
require("kanagawa").load("lotus")

vim.opt.shell = "bash"
vim.opt.shellcmdflag = "-c"
vim.opt.shellquote = ""
vim.opt.shellxquote = ""
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = false
vim.opt.list = true
vim.opt.listchars:append("trail:@")

require('telescope').load_extension('fzf')

