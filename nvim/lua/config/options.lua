-- Only options that differ from LazyVim's defaults.
-- https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua

vim.opt.commentstring = "# %s"
vim.g.lazyvim_ts_lsp = "vtsls"

vim.opt.list = false
vim.opt.wrap = true
vim.opt.linebreak = true
vim.opt.breakindent = true
vim.opt.breakindentopt = "shift:2"
vim.opt.showbreak = "  "
vim.opt.scrolloff = 6
vim.opt.sidescroll = 1
vim.opt.updatetime = 250
vim.opt.timeoutlen = 400
