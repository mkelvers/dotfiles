return {
  {
    "rose-pine/neovim",
    name = "rose-pine",
    lazy = false,
    priority = 1000,
    opts = {
      variant = "moon",
      styles = {
        italic = false,
        transparency = true,
      },
      highlight_groups = {
        NormalFloat = {
          bg = "NONE",
        },
      },
    },
  },
  {
    "folke/tokyonight.nvim",
    opts = {
      style = "night",
      transparent = true,
      styles = {
        comments = {
          italic = false,
        },
        keywords = {
          italic = false,
        },
        sidebars = "transparent",
        floats = "transparent",
      },
    },
  },
}
