vim.cmd("highlight clear")
if vim.fn.exists("syntax_on") == 1 then
  vim.cmd("syntax reset")
end
vim.o.termguicolors = true
vim.o.background = "dark"
vim.g.colors_name = "frutiger-aero"

local c = {
  navy   = "#0A2540", -- deep water
  glass  = "#123B5E", -- raised glass surfaces
  glass2 = "#1B4F7A", -- selections
  sky    = "#6CCBFF",
  aqua   = "#3DDBD9",
  mint   = "#7FE3B8",
  green  = "#8BE04E",
  lime   = "#B6F36B",
  yellow = "#FFD36B",
  red    = "#FF7A90",
  white  = "#EAF8FF",
  gray   = "#7FB2D1",
  dim    = "#4A7A9B",
}

local function hl(name, spec)
  vim.api.nvim_set_hl(0, name, spec)
end

-- Editor (background left transparent so the blurred window shows through)
hl("Normal", { fg = c.white, bg = "NONE" })
hl("NormalNC", { fg = c.white, bg = "NONE" })
hl("NormalFloat", { fg = c.white, bg = c.glass })
hl("FloatBorder", { fg = c.sky, bg = c.glass })
hl("FloatTitle", { fg = c.navy, bg = c.sky, bold = true })
hl("SignColumn", { bg = "NONE" })
hl("EndOfBuffer", { fg = c.navy })
hl("CursorLine", { bg = c.glass })
hl("CursorLineNr", { fg = c.yellow, bold = true })
hl("LineNr", { fg = c.dim })
hl("ColorColumn", { bg = c.glass })
hl("Visual", { bg = c.glass2 })
hl("Search", { fg = c.navy, bg = c.yellow })
hl("CurSearch", { fg = c.navy, bg = c.green })
hl("IncSearch", { fg = c.navy, bg = c.green })
hl("MatchParen", { fg = c.yellow, bg = c.glass2, bold = true })
hl("Folded", { fg = c.gray, bg = c.glass })
hl("WinSeparator", { fg = c.glass2 })
hl("NonText", { fg = c.dim })
hl("Whitespace", { fg = c.glass2 })
hl("Directory", { fg = c.sky })
hl("Title", { fg = c.aqua, bold = true })
hl("ErrorMsg", { fg = c.red })
hl("WarningMsg", { fg = c.yellow })
hl("MoreMsg", { fg = c.green })
hl("Question", { fg = c.green })

-- Statusline, tabline, popup menu
hl("StatusLine", { fg = c.white, bg = c.glass })
hl("StatusLineNC", { fg = c.gray, bg = c.glass })
hl("TabLine", { fg = c.gray, bg = c.glass })
hl("TabLineSel", { fg = c.navy, bg = c.sky, bold = true })
hl("TabLineFill", { bg = "NONE" })
hl("Pmenu", { fg = c.white, bg = c.glass })
hl("PmenuSel", { fg = c.navy, bg = c.sky, bold = true })
hl("PmenuSbar", { bg = c.glass2 })
hl("PmenuThumb", { bg = c.sky })

-- Syntax (treesitter groups link to these by default)
hl("Comment", { fg = c.gray, italic = true })
hl("Constant", { fg = c.yellow })
hl("String", { fg = c.green })
hl("Character", { fg = c.green })
hl("Number", { fg = c.yellow })
hl("Boolean", { fg = c.yellow })
hl("Float", { fg = c.yellow })
hl("Identifier", { fg = "#CFEFFF" })
hl("Function", { fg = c.sky })
hl("Statement", { fg = c.aqua })
hl("Keyword", { fg = c.aqua, bold = true })
hl("Operator", { fg = "#BFE6F7" })
hl("PreProc", { fg = c.mint })
hl("Type", { fg = c.lime })
hl("Special", { fg = c.aqua })
hl("Delimiter", { fg = c.gray })
hl("Underlined", { underline = true })
hl("Todo", { fg = c.navy, bg = c.yellow, bold = true })
hl("Error", { fg = c.red })

-- Diagnostics
hl("DiagnosticError", { fg = c.red })
hl("DiagnosticWarn", { fg = c.yellow })
hl("DiagnosticInfo", { fg = c.sky })
hl("DiagnosticHint", { fg = c.aqua })
hl("DiagnosticOk", { fg = c.green })
hl("DiagnosticUnderlineError", { undercurl = true, sp = c.red })
hl("DiagnosticUnderlineWarn", { undercurl = true, sp = c.yellow })
hl("DiagnosticUnderlineInfo", { undercurl = true, sp = c.sky })
hl("DiagnosticUnderlineHint", { undercurl = true, sp = c.aqua })

-- Diff and git
hl("DiffAdd", { bg = "#1F4D3A" })
hl("DiffChange", { bg = "#1F4466" })
hl("DiffDelete", { bg = "#5A2A3A" })
hl("DiffText", { bg = "#2F6D9A" })
hl("Added", { fg = c.green })
hl("Changed", { fg = c.sky })
hl("Removed", { fg = c.red })

-- Plugins
hl("TelescopeSelection", { fg = c.white, bg = c.glass2 })
hl("TelescopeMatching", { fg = c.yellow, bold = true })
