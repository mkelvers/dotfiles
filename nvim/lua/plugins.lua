return {
  -- {
  --   "rose-pine/neovim",
  --   name = "rose-pine",
  --   lazy = false,
  --   priority = 1000,
  --   opts = {
  --     styles = {
  --       transparency = true,
  --     },
  --   },
  --   config = function(_, opts)
  --     require("rose-pine").setup(opts)
  --     vim.cmd.colorscheme("rose-pine")
  --   end,
  -- },
  -- Set the colorscheme explicitly.
  {
    "folke/tokyonight.nvim",
    lazy = false,
    priority = 1000,
    opts = {
      style = "storm",
      transparent = true,
      styles = {
        sidebars = "transparent",
        floats = "transparent",
      },
    },
    config = function(_, opts)
      require("tokyonight").setup(opts)
      vim.cmd.colorscheme("tokyonight-storm")
    end,
  },

  -- Remove UI extras while keeping picker and explorer.
  {
    "folke/snacks.nvim",
    opts = {
      dashboard = {
        enabled = false,
      },
      notifier = {
        enabled = false,
      },
      picker = {
        icons = {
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
              hidden = {
                "input",
              },
            },
            actions = {
              -- Toggle hidden and ignored files together.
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

  -- Keep completion compact and borderless.
  {
    "saghen/blink.cmp",
    event = "VimEnter",
    version = "1.*",
    dependencies = {
      "rafamadriz/friendly-snippets",
    },
    opts = {
      appearance = {
        nerd_font_variant = "mono",
      },
      completion = {
        list = {
          selection = {
            preselect = true,
            auto_insert = false,
          },
        },
        documentation = {
          auto_show = true,
          auto_show_delay_ms = 300,
          window = {
            border = "none",
            scrollbar = false,
          },
        },
        menu = {
          border = "none",
          min_width = 40,
          max_height = 10,
          scrollbar = false,
          draw = {
            padding = {
              0,
              1,
            },
            gap = 1,
            columns = {
              {
                "kind_icon",
              },
              {
                "label",
                "label_description",
                gap = 1,
              },
            },
          },
        },
      },
      sources = {
        default = {
          "lsp",
          "path",
          "snippets",
          "buffer",
          "lazydev",
        },
        providers = {
          lazydev = {
            module = "lazydev.integrations.blink",
            score_offset = 100,
          },
        },
      },
      signature = {
        enabled = true,
        window = {
          border = "none",
          scrollbar = false,
        },
      },
      fuzzy = {
        implementation = "prefer_rust",
      },
    },
  },

  -- Keep the statusline minimal.
  {
    "nvim-lualine/lualine.nvim",
    opts = {
      options = {
        component_separators = "",
        section_separators = "",
        globalstatus = true,
      },
      sections = {
        lualine_a = {
          "mode",
        },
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
        lualine_x = {
          {
            "encoding",
            fmt = string.upper,
          },
        },
        lualine_y = {},
        lualine_z = {
          "location",
        },
      },
      inactive_sections = {
        lualine_a = {},
        lualine_b = {
          {
            "filename",
            path = 1,
          },
        },
        lualine_c = {},
        lualine_x = {
          "location",
        },
        lualine_y = {},
        lualine_z = {},
      },
    },
  },

  -- Add schemas for jsonls.
  {
    "b0o/SchemaStore.nvim",
    lazy = true,
    version = false,
  },

  {
    "neovim/nvim-lspconfig",
    opts = function(_, opts)
      opts.inlay_hints = {
        enabled = false,
      }

      opts.servers = opts.servers or {}
      opts.servers.jsonls = {
        filetypes = {
          "json",
          "jsonc",
        },
        settings = {
          json = {
            schemas = require("schemastore").json.schemas(),
            validate = {
              enable = true,
            },
          },
        },
      }
    end,
  },

  {
    "mason-org/mason-lspconfig.nvim",
    opts = function(_, opts)
      opts.ensure_installed = opts.ensure_installed or {}
      vim.list_extend(opts.ensure_installed, {
        "jsonls",
      })
    end,
  },
}
