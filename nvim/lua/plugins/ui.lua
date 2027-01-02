local theme = require("util.theme")

local function mode(color)
  return {
    a = { fg = color, bg = "NONE" },
    b = { fg = theme.palette.subtle, bg = "NONE" },
    c = { fg = theme.palette.muted, bg = "NONE" },
  }
end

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
          theme = {
            normal = mode(theme.palette.iris),
            insert = mode(theme.palette.leaf),
            visual = mode(theme.palette.gold),
            replace = mode(theme.palette.love),
            command = mode(theme.palette.rose),
            inactive = mode(theme.palette.muted),
          },
        },
        sections = {
          lualine_a = {
            {
              "mode",
              fmt = string.lower,
            },
          },
          lualine_b = {
            {
              "filename",
              path = 1,
              symbols = {
                modified = " [+]",
                readonly = " [-]",
                unnamed = "",
                newfile = "[New]",
              },
            },
          },
          lualine_c = {},
          lualine_x = {},
          lualine_y = {},
          lualine_z = {
            {
              "location",
              color = { fg = theme.palette.muted },
            },
          },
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
      views = {
        cmdline_popup = {
          position = {
            row = "30%",
            col = "50%",
          },
          border = {
            style = "none",
            padding = { 0, 1 },
          },
        },
      },
    },
  },

  {
    "MeanderingProgrammer/render-markdown.nvim",
    ft = "markdown",
    opts = {
      heading = {
        sign = false,
        icons = {},
        backgrounds = {},
      },
      code = {
        sign = false,
        language_icon = false,
        border = "thin",
      },
      bullet = {
        icons = { "·" },
      },
    },
  },

  {
    "folke/which-key.nvim",
    opts = {
      icons = {
        mappings = false,
        separator = "",
        group = "",
      },
      win = {
        border = "solid",
        title = false,
      },
      show_help = false,
    },
  },
}
