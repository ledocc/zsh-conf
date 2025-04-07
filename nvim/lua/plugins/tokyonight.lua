return {
	"folke/tokyonight.nvim",
	lazy = false,
	priority = 1002,
	opts = {},
	config = function()
		-- chargement du thème
		vim.cmd([[colorscheme tokyonight-day]])
	end,
}
