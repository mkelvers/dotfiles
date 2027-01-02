local project_pathspec = { ".", ":!node_modules", ":!.git" }
local project_picker = { hidden = true, exclude = { "node_modules", ".git" } }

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

vim.keymap.del("n", "<leader>uz")
vim.keymap.del({ "n", "x" }, "<leader>gB")
