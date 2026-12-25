require("config.lazy")

vim.g.mapleader = " "

-- require("kanagawa").load("wave")
require("kanagawa").load("dragon")
-- require("kanagawa").load("lotus")

vim.opt.shell = "zsh"
vim.opt.shellcmdflag = "-ic"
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

vim.env.PYTHONUTF8 = "1"
vim.env.PYTHONIOENCODING = "utf-8"

vim.keymap.set("n", "<Esc>", function()
	vim.cmd("nohlsearch")
	vim.fn.setreg("/", "")
end)

