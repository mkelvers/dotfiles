-- Compatibility for existing sessions using :colorscheme appearance.
vim.o.background = "dark"
require("lazy").load({ plugins = { "tokyonight.nvim" } })
vim.cmd.colorscheme("tokyonight-night")
