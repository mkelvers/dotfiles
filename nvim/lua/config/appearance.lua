local M = {}

function M.setup()
  require("lazy").load({ plugins = { "rose-pine" } })
  vim.cmd.colorscheme("rose-pine")
end

return M
