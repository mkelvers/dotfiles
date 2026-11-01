return {
  {
    "folke/tokyonight.nvim",
    lazy = false,
    priority = 1000,
    opts = {
      style = "night",
      transparent = false,
    },
  },
  { "projekt0n/github-nvim-theme", name = "github-nvim-theme", lazy = true },
  -- Unused colorschemes LazyVim installs by default.
  { "catppuccin/nvim", name = "catppuccin", enabled = false },

  -- Plugins LazyVim installs that I don't use.
  { "folke/todo-comments.nvim", enabled = false },
  { "MagicDuck/grug-far.nvim", enabled = false },
  { "folke/persistence.nvim", enabled = false },
  { "folke/flash.nvim", enabled = false },
  { "folke/trouble.nvim", enabled = false },
}
