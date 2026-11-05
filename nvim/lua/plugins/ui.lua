return {
  {
    "rose-pine/neovim",
    name = "rose-pine",
    lazy = false,
    priority = 1000,
    opts = {
      variant = "main",
      styles = { transparency = true },
    },
  },
  { "folke/tokyonight.nvim", enabled = false },
  { "catppuccin/nvim", name = "catppuccin", enabled = false },

  { "folke/todo-comments.nvim", enabled = false },
  { "MagicDuck/grug-far.nvim", enabled = false },
  { "folke/persistence.nvim", enabled = false },
  { "folke/flash.nvim", enabled = false },
  { "folke/trouble.nvim", enabled = false },
}
