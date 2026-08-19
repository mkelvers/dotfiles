-- Classic Ubuntu/Vim colors with a small Y2K accent palette.
local p = {
  bg = "#300a24",
  panel = "#431536",
  line = "#555753",
  fg = "#eeeeec",
  muted = "#8f8f8f",
  plum = "#ad7fa8",
  red = "#ef2929",
  green = "#8ae234",
  yellow = "#fce94f",
  blue = "#729fcf",
  cyan = "#34e2e2",
}

vim.cmd("highlight clear")
if vim.fn.exists("syntax_on") == 1 then
  vim.cmd("syntax reset")
end
vim.o.background = "dark"
vim.g.colors_name = "y2k"

local groups = {
  Normal = { fg = p.fg, bg = p.bg },
  NormalFloat = { fg = p.fg, bg = p.panel },
  SignColumn = { fg = p.muted, bg = p.bg },
  EndOfBuffer = { fg = p.line, bg = p.bg },
  Cursor = { fg = p.bg, bg = p.fg },
  CursorLine = { bg = p.line },
  CursorLineNr = { fg = p.yellow, bold = true },
  LineNr = { fg = p.muted },
  Visual = { bg = p.line, fg = p.fg },
  Search = { bg = p.yellow, fg = p.bg },
  IncSearch = { bg = p.cyan, fg = p.bg },
  YankHighlight = { bg = p.yellow, fg = p.bg, bold = true },
  MatchParen = { bg = p.plum, fg = p.bg, bold = true },
  Pmenu = { bg = p.panel, fg = p.fg },
  PmenuSel = { bg = p.blue, fg = p.bg, bold = true },
  FloatBorder = { fg = p.plum, bg = p.panel },
  WinSeparator = { fg = p.line },
  StatusLine = { fg = p.fg, bg = p.panel },
  StatusLineNC = { fg = p.muted, bg = p.bg },
  TabLine = { fg = p.muted, bg = p.bg },
  TabLineFill = { bg = p.bg },
  TabLineSel = { fg = p.fg, bg = p.panel, bold = true },
  BufferLineFill = { bg = p.bg },
  BufferLineBackground = { fg = p.muted, bg = p.bg },
  BufferLineBufferSelected = { fg = p.fg, bg = p.panel, bold = true },
  BufferLineBufferVisible = { fg = p.muted, bg = p.bg },
  BufferLineSeparator = { fg = p.bg, bg = p.bg },
  BufferLineIndicatorSelected = { fg = p.cyan, bg = p.panel },
  Directory = { fg = p.cyan },
  Title = { fg = p.yellow, bold = true },
  Comment = { fg = p.muted },
  Constant = { fg = p.cyan },
  String = { fg = p.green },
  Character = { fg = p.green },
  Number = { fg = p.yellow },
  Boolean = { fg = p.yellow },
  Identifier = { fg = p.fg },
  Function = { fg = p.blue },
  Statement = { fg = p.plum },
  Keyword = { fg = p.plum },
  Type = { fg = p.cyan },
  Special = { fg = p.red },
  Error = { fg = p.red, bold = true },
  DiagnosticError = { fg = p.red },
  DiagnosticWarn = { fg = p.yellow },
  DiagnosticInfo = { fg = p.cyan },
  DiagnosticHint = { fg = p.green },
  DiffAdd = { fg = p.green, bg = "#20351d" },
  DiffChange = { fg = p.yellow, bg = "#3d3215" },
  DiffDelete = { fg = p.red, bg = "#401b24" },
  GitSignsAdd = { fg = p.green },
  GitSignsChange = { fg = p.yellow },
  GitSignsDelete = { fg = p.red },
  Todo = { fg = p.bg, bg = p.yellow, bold = true },
}

for group, opts in pairs(groups) do
  vim.api.nvim_set_hl(0, group, opts)
end

for _, group in ipairs({ "@markup.heading", "@markup.heading.1.markdown", "@markup.heading.2.markdown" }) do
  vim.api.nvim_set_hl(0, group, { fg = p.yellow, bold = true })
end

for group, opts in pairs({
  ["@tag"] = { fg = p.blue },
  ["@tag.builtin"] = { fg = p.blue },
  ["@tag.delimiter"] = { fg = p.muted },
  ["@tag.attribute"] = { fg = p.cyan },
  ["@attribute"] = { fg = p.cyan },
  ["@property"] = { fg = p.cyan },
  ["@string"] = { fg = p.green },
  ["@string.escape"] = { fg = p.yellow },
  ["@variable"] = { fg = p.fg },
  ["@variable.builtin"] = { fg = p.plum },
  ["@function"] = { fg = p.blue },
  ["@function.call"] = { fg = p.blue },
  ["@type"] = { fg = p.cyan },
  ["@keyword"] = { fg = p.plum },
  ["@operator"] = { fg = p.yellow },
  ["@punctuation.bracket"] = { fg = p.muted },
  ["@punctuation.delimiter"] = { fg = p.muted },
}) do
  vim.api.nvim_set_hl(0, group, opts)
end

for _, group in ipairs({ "@markup.strikethrough", "@markup.strikethrough.markdown", "markdownStrike", "htmlStrike" }) do
  vim.api.nvim_set_hl(0, group, { fg = p.muted, strikethrough = true })
end
