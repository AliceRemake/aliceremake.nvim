return {
	"jake-stewart/multicursor.nvim",
	branch = "1.0",
	config = function()
		local mc = require("multicursor-nvim")
		mc.setup()
		local set = vim.keymap.set
		set({ "n", "x" }, "<C-n>", function() mc.matchAddCursor(1) end)
		set({ "n", "x" }, "<C-p>", function() mc.matchAddCursor(-1) end)
		set({ "n", "x" }, "<C-j>", function() mc.lineAddCursor(1) end)
		set({ "n", "x" }, "<C-k>", function() mc.lineAddCursor(-1) end)
		mc.addKeymapLayer(function(layerSet)
			layerSet({ "n", "x" }, "<Esc>", function() mc.clearCursors() end)
		end)
	end,
}
