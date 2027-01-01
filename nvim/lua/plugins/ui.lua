local theme = require("util.theme")

return {
  {
    "rose-pine/neovim",
    name = "rose-pine",
    lazy = false,
    priority = 1000,
    opts = {
      variant = "main",
      styles = {
        transparency = true,
        bold = false,
        italic = false,
      },
      palette = {
        main = theme.palette,
      },
      groups = {
        border = "overlay",
        git_add = "leaf",
        git_change = "gold",
      },
      highlight_groups = theme.highlights,
    },
  },

  {
    "nvim-lualine/lualine.nvim",
    opts = function()
      return {
        options = {
          component_separators = "",
          section_separators = "",
          globalstatus = true,
          theme = "auto",
        },
        sections = {
          lualine_a = { "mode" },
          lualine_b = {
            {
              "filename",
              path = 1,
              symbols = {
                modified = " [+]",
                readonly = " [-]",
                unnamed = "[No Name]",
                newfile = "[New]",
              },
            },
          },
          lualine_c = {},
          lualine_x = {},
          lualine_y = {},
          lualine_z = { "location" },
        },
        inactive_sections = {
          lualine_a = {},
          lualine_b = { "filename" },
          lualine_c = {},
          lualine_x = {},
          lualine_y = {},
          lualine_z = {},
        },
      }
    end,
  },

  {
    "folke/noice.nvim",
    opts = {
      notify = {
        enabled = false,
      },
    },
  },
}
