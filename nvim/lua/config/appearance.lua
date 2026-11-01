-- Follows the terminal (Ghostty) appearance: GitHub Light / Tokyo Night Night.
-- Neovim sets 'background' from the terminal and, on change, re-sources the
-- active colorscheme, which fires ColorScheme. We swap schemes there.
local M = {}

local LIGHT = "github_light_default"
local DARK = "tokyonight-night"

function M.apply()
  require("lazy").load({ plugins = { "tokyonight.nvim", "github-nvim-theme" } })
  local want = vim.o.background == "light" and LIGHT or DARK
  if vim.g.colors_name ~= want then
    vim.cmd.colorscheme(want)
  end
end

function M.setup()
  M.apply()
  vim.api.nvim_create_autocmd("ColorScheme", {
    group = vim.api.nvim_create_augroup("appearance", { clear = true }),
    callback = function()
      vim.schedule(M.apply)
    end,
  })
end

return M
