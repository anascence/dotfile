-- Render markdown in the buffer (headings, tables, code blocks, checkboxes)
return {
	"MeanderingProgrammer/render-markdown.nvim",
	ft = { "markdown" },
	dependencies = {
		"nvim-treesitter/nvim-treesitter",
		"nvim-tree/nvim-web-devicons",
	},
	---@module 'render-markdown'
	---@type render.md.UserConfig
	opts = {},
	keys = {
		{ "<leader>mp", "<cmd>RenderMarkdown toggle<CR>", ft = "markdown", desc = "[M]arkdown [P]review toggle" },
	},
}
