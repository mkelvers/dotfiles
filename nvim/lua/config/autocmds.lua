-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

vim.api.nvim_create_autocmd("User", {
  pattern = "VeryLazy",
  callback = function()
    -- Keep Snacks panels aligned with the Vim-style palette.
    for group, opts in pairs({
      SnacksPicker = { fg = "#eeeeec", bg = "#300a24" },
      SnacksPickerList = { fg = "#eeeeec", bg = "#300a24" },
      SnacksPickerPreview = { fg = "#eeeeec", bg = "#300a24" },
      SnacksPickerInput = { fg = "#eeeeec", bg = "#431536" },
      SnacksPickerBorder = { fg = "#ad7fa8", bg = "#300a24" },
      SnacksPickerPrompt = { fg = "#34e2e2", bold = true },
      SnacksPickerTitle = { fg = "#fce94f", bold = true },
      SnacksPickerSelected = { bg = "#555753", fg = "#eeeeec", bold = true },
      SnacksPickerMatch = { fg = "#fce94f", bold = true },
      SnacksPickerDir = { fg = "#34e2e2" },
      BufferLineFill = { bg = "#300a24" },
      BufferLineBackground = { fg = "#8f8f8f", bg = "#300a24" },
      BufferLineBufferSelected = { fg = "#eeeeec", bg = "#431536", bold = true },
      BufferLineBufferVisible = { fg = "#8f8f8f", bg = "#300a24" },
      BufferLineSeparator = { fg = "#300a24", bg = "#300a24" },
      BufferLineIndicatorSelected = { fg = "#34e2e2", bg = "#431536" },
    }) do
      vim.api.nvim_set_hl(0, group, opts)
    end
  end,
})

vim.api.nvim_create_autocmd("TextYankPost", {
  desc = "Flash yanked text",
  callback = function()
    vim.highlight.on_yank({ higroup = "YankHighlight", timeout = 150 })
  end,
})
