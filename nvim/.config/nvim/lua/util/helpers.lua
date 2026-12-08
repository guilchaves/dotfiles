local M = {}

-- Used when the shared themes package isn't linked on this machine.
local fallback = {
	colorscheme = "gruvbox-material",
	line_nr = { fg = "#e9b143", bg = "#32302f", bold = true },
	line_nr_other = { fg = "#5a524c", bold = false },
}

-- The active system theme; switch with `theme <name>` in a shell.
local ok, theme = pcall(dofile, vim.fn.expand("~/.config/themes/current/nvim.lua"))
M.theme = ok and theme or fallback

function M.apply_colors()
	vim.cmd.colorscheme(M.theme.colorscheme)
	vim.opt.signcolumn = "no"
	vim.cmd([[
		highlight CursorLineNr ctermfg=NONE ctermbg=NONE guifg=NONE guibg=NONE
	]])
	vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
	M.color_lines()
end

function M.color_lines()
	vim.api.nvim_set_hl(0, "LineNrAbove", M.theme.line_nr_other)
	vim.api.nvim_set_hl(0, "LineNr", M.theme.line_nr)
	vim.api.nvim_set_hl(0, "LineNrBelow", M.theme.line_nr_other)
end

return M
