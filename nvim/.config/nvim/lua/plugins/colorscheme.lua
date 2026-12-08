local helpers = require("util.helpers")

-- Both are installed; only the one the system theme names gets applied.
local function apply_if_active(colorscheme)
	if helpers.theme.colorscheme == colorscheme then
		helpers.apply_colors()
	end
end

return {
	{
		"sainnhe/gruvbox-material",
		name = "gruvbox-material",
		lazy = false,
		priority = 1000,
		config = function()
			vim.g.gruvbox_material_enable_italic = true
			vim.g.gruvbox_material_transparent_background = 1
			vim.g.gruvbox_material_foreground = "mix"
			vim.g.gruvbox_material_background = "medium"
			apply_if_active("gruvbox-material")
		end,
	},
	{
		"rebelot/kanagawa.nvim",
		lazy = false,
		priority = 1000,
		config = function()
			require("kanagawa").setup({ transparent = true })
			apply_if_active("kanagawa-dragon")
		end,
	},
}
