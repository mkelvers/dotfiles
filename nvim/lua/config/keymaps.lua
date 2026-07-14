-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

local project_pathspec = { ".", ":!node_modules", ":!.git" }
local project_picker = { hidden = true, exclude = { "node_modules", ".git" } }

-- Include untracked files in git pickers.
vim.keymap.set("n", "<leader>ff", function()
  local root = Snacks.git.get_root()
  return root and Snacks.picker.git_files({ untracked = true }) or Snacks.picker.files(project_picker)
end, { desc = "Find Files (git + untracked)" })

vim.keymap.set("n", "<leader>fg", function()
  local root = Snacks.git.get_root()
  return root and Snacks.picker.git_grep({
    untracked = true,
    pathspec = project_pathspec,
  }) or Snacks.picker.grep(project_picker)
end, { desc = "Grep Files (git + untracked)" })

vim.keymap.set("n", "<leader>fr", function()
  require("remove").run()
end, {
  desc = "Find and remove across project",
})
