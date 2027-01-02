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

local grep = {
  format = picker.format_match,
  transform = picker.title_with_path,
}

local lsp = {
  format = picker.format_match,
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

          git_grep = grep,
          grep = grep,
          grep_word = grep,

          lsp_declarations = lsp,
          lsp_definitions = lsp,
          lsp_implementations = lsp,
          lsp_references = lsp,
          lsp_type_definitions = lsp,

          explorer = {
            focus = "list",
            layout = "sidebar",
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
      {
        "<leader>.",
        false,
      },
      {
        "<leader>S",
        false,
      },
    },
  },
}
