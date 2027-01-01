return {
  -- Keep Snacks for finding, grep, and the filesystem sidebar.
  {
    "folke/snacks.nvim",
    opts = {
      indent = {
        enabled = false,
      },
      scope = {
        enabled = false,
      },
      dashboard = {
        enabled = false,
      },
      notifier = {
        enabled = false,
      },
      picker = {
        icons = {
          files = {
            enabled = false,
          },
          git = {
            enabled = false,
          },
          tree = {
            vertical = "  ",
            middle = "  ",
            last = "  ",
          },
        },
        sources = {
          explorer = {
            focus = "list",
            layout = {
              preset = "sidebar",
              preview = false,
              hidden = { "input" },
              layout = {
                width = 34,
                min_width = 34,
                max_width = 40,
              },
            },
            actions = {
              toggle_hidden_all = function(picker)
                local show = not picker.opts.hidden
                picker.opts.hidden = show
                picker.opts.ignored = show
                picker.list:set_target()
                picker:find()
              end,
            },
            win = {
              list = {
                wo = {
                  wrap = false,
                },
                keys = {
                  H = "toggle_hidden_all",
                },
              },
            },
          },
        },
      },
    },
    keys = {
      {
        "<leader>n",
        false,
      },
      {
        "<leader>un",
        false,
      },
    },
  },

  -- Disable duplicate notifications.
  {
    "folke/noice.nvim",
    opts = {
      notify = {
        enabled = false,
      },
    },
  },

  -- Keep the statusline minimal.
  {
    "nvim-lualine/lualine.nvim",
    opts = function(_, _)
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
}
