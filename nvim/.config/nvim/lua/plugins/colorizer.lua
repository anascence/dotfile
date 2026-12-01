-- Highlight color codes (#rrggbb, rgb(), hsl()) with their actual color
return {
	"catgoose/nvim-colorizer.lua",
	event = "BufReadPre",
	opts = {
		filetypes = { "css", "scss", "javascript", "typescript", "javascriptreact", "typescriptreact", "html" },
	},
}
