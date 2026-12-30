require("config.lazy")

vim.g.mapleader = " "

-- require("kanagawa").load("wave")
require("kanagawa").load("dragon")
-- require("kanagawa").load("lotus")

vim.opt.shell = "zsh"
vim.opt.shellcmdflag = "-c"
vim.opt.shellquote = ""
vim.opt.shellxquote = ""
vim.opt.shellpipe = "2>&1| tee '%s'"
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = false
vim.opt.list = true
vim.opt.listchars:append("trail:@")
vim.opt.showmode = false
vim.opt.cmdheight = 0
vim.opt.autoread = true

vim.env.PYTHONUTF8 = "1"
vim.env.PYTHONIOENCODING = "utf-8"

vim.keymap.set("n", "<Esc>", function()
	vim.cmd("nohlsearch")
	vim.fn.setreg("/", "")
end)

vim.keymap.set("n", "<C-l>", "<cmd>checktime<CR>", {
	desc = "Check for external file changes",
})

