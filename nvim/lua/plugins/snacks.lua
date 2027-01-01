local picker = require("util.picker")

local function toggle_hidden_all(explorer)
  local show = not explorer.opts.hidden
  explorer.opts.hidden = show
  explorer.opts.ignored = show
  explorer.list:set_target()
  explorer:find()
end

local list = {
  layout = "list",
}

return {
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
        layouts = picker.layouts,
        layout = {
          preset = function()
            return vim.o.columns >= 120 and "panel" or "list"
          end,
        },
        formatters = {
          file = {
            filename_first = true,
          },
        },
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
        win = {
          list = {
            wo = {
              cursorlineopt = "both",
            },
          },
        },
        sources = {
          buffers = list,
          files = list,
          git_files = list,
          recent = list,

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
              toggle_hidden_all = toggle_hidden_all,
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
}
