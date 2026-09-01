-- Codex-dark — matches ghostty/themes/codex-dark and the screenshot.
-- Dark desaturated black #0f0f14, muted grays, cyan #7dcfff as accent.
local p = {
  bg = "#0f0f14",
  panel = "#1a1b26",
  line = "#2b2d3f",
  fg = "#d8d8de",
  muted = "#8b8d9e",
  plum = "#bb9af7",
  red = "#f7768e",
  green = "#9ece6a",
  yellow = "#e0af68",
  blue = "#7aa2f7",
  cyan = "#7dcfff",
}

vim.cmd("highlight clear")
if vim.fn.exists("syntax_on") == 1 then
  vim.cmd("syntax reset")
end
vim.o.background = "dark"
vim.g.colors_name = "codex-dark"

local groups = {
  Normal = { fg = p.fg, bg = p.bg },
  NormalFloat = { fg = p.fg, bg = p.panel },
  SignColumn = { fg = p.muted, bg = p.bg },
  EndOfBuffer = { fg = p.line, bg = p.bg },
  Cursor = { fg = p.bg, bg = p.fg },
  CursorLine = { bg = p.panel },
  CursorLineNr = { fg = p.cyan, bold = true },
  LineNr = { fg = p.muted },
  Visual = { bg = p.line, fg = p.fg },
  Search = { bg = p.yellow, fg = p.bg },
  IncSearch = { bg = p.cyan, fg = p.bg },
  CurSearch = { bg = p.cyan, fg = p.bg, bold = true },
  YankHighlight = { bg = p.yellow, fg = p.bg, bold = true },
  MatchParen = { bg = p.plum, fg = p.bg, bold = true },
  Pmenu = { bg = p.panel, fg = p.fg },
  PmenuSel = { bg = p.blue, fg = p.bg, bold = true },
  FloatBorder = { fg = p.muted, bg = p.panel },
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
  Title = { fg = p.fg, bold = true },
  Comment = { fg = p.muted, italic = true },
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
  DiffAdd = { fg = p.green, bg = "#1e2a1e" },
  DiffChange = { fg = p.yellow, bg = "#2a2520" },
  DiffDelete = { fg = p.red, bg = "#2a1c24" },
  GitSignsAdd = { fg = p.green },
  GitSignsChange = { fg = p.yellow },
  GitSignsDelete = { fg = p.red },
  Todo = { fg = p.bg, bg = p.cyan, bold = true },
}

for group, opts in pairs(groups) do
  vim.api.nvim_set_hl(0, group, opts)
end

for _, group in ipairs({ "@markup.heading", "@markup.heading.1.markdown", "@markup.heading.2.markdown" }) do
  vim.api.nvim_set_hl(0, group, { fg = p.fg, bold = true })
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
  ["@operator"] = { fg = p.muted },
  ["@punctuation.bracket"] = { fg = p.muted },
  ["@punctuation.delimiter"] = { fg = p.muted },
}) do
  vim.api.nvim_set_hl(0, group, opts)
end

for _, group in ipairs({ "@markup.strikethrough", "@markup.strikethrough.markdown", "markdownStrike", "htmlStrike" }) do
  vim.api.nvim_set_hl(0, group, { fg = p.muted, strikethrough = true })
end
