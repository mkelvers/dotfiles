-- Wrap is on globally, so skip LazyVim's wrap+spell for text filetypes.
vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

vim.api.nvim_create_autocmd("TextYankPost", {
  desc = "Flash yanked text",
  callback = function()
    vim.hl.on_yank({ timeout = 150 })
  end,
})
