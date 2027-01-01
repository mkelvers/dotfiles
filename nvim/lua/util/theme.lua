local M = {}

M.palette = {
  _nc = "#0e1019",
  base = "#10121c",
  surface = "#191c2b",
  overlay = "#1c2030",

  muted = "#5f6684",
  comment = "#7a82a3",
  subtle = "#9299b8",
  text = "#c8cde0",
  bright = "#eef1ff",

  love = "#ff7a93",
  pink = "#f5a8c8",
  gold = "#f5d7a1",
  leaf = "#a5d6a0",
  foam = "#86dcd8",
  rose = "#8ec8ff",
  pine = "#b3a1ff",
  iris = "#b3a1ff",

  highlight_low = "#161926",
  highlight_med = "#1c2030",
  highlight_high = "#2b3050",
}

M.highlights = {
  -- Code
  Boolean = { fg = "pink" },
  Comment = { fg = "comment" },
  Number = { fg = "pink" },
  ["@constant.builtin"] = { fg = "pink" },
  ["@constant.macro"] = { fg = "rose" },
  ["@function.builtin"] = { fg = "rose" },
  ["@function.method.call"] = { fg = "rose" },
  ["@lsp.type.macro"] = { fg = "rose" },
  ["@parameter"] = { fg = "text" },
  ["@property"] = { fg = "bright" },
  ["@variable.builtin"] = { fg = "iris" },
  ["@variable.member"] = { fg = "bright" },
  ["@variable.parameter"] = { fg = "text" },

  -- Editor
  CursorLine = { bg = "overlay" },
  CursorLineNr = { fg = "text" },
  Directory = { fg = "text" },
  LspReferenceRead = { bg = "overlay" },
  LspReferenceText = { bg = "overlay" },
  LspReferenceWrite = { bg = "overlay" },
  -- rose-pine fades Visual to 15% unless blend is set.
  Visual = { bg = "highlight_high", blend = 100 },
  WinSeparator = { fg = "overlay" },
}

return M
