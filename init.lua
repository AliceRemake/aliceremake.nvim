require("config.lazy")

vim.g.mapleader = " "

-- require("kanagawa").load("wave")
require("kanagawa").load("dragon")
-- require("kanagawa").load("lotus")

if vim.fn.has("win32") == 0 then
	vim.opt.shell = "zsh"
	vim.opt.shellcmdflag = "-c"
	vim.opt.shellquote = ""
	vim.opt.shellxquote = ""
end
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

vim.o.autoread = true

local function reload_all()
	local view = vim.fn.winsaveview()
	local buf = vim.api.nvim_get_current_buf()
	local ft = vim.bo[buf].filetype
	local bt = vim.bo[buf].buftype

	if ft == "oil" then
		local ok, oil = pcall(require, "oil")
		local dir = ok and oil.get_current_dir(buf) or nil
		if dir then
			oil.open(dir)
		else
			vim.cmd("silent! edit!")
		end
	elseif bt == "" and vim.api.nvim_buf_get_name(buf) ~= "" then
		vim.cmd("silent! edit!")
	else
		vim.cmd("silent! checktime")
	end

	pcall(vim.cmd, "silent! Gitsigns refresh")
	if vim.wo.diff then
		vim.cmd("silent! diffupdate")
	end
	vim.fn.winrestview(view)
	vim.cmd("redraw")
end

vim.keymap.set("n", "<C-l>", reload_all, {
	desc = "Reload buffer/diff/oil",
})

