return {
  {
    "folke/persistence.nvim",
    event = "VimEnter",
    opts = {
      need = 1,
      branch = true,
    },
    config = function(_, opts)
      require("persistence").setup(opts)

      -- Bare `nvim` in a project reopens its last layout and buffers.
      if vim.fn.argc() == 0 and vim.fn.getcwd() ~= vim.env.HOME then
        vim.schedule(function()
          require("persistence").load()
        end)
      end
    end,
  },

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
    opts = function(_, _)
      local colors = {
        bg = "#300a24",
        panel = "#431536",
        fg = "#eeeeec",
        cyan = "#34e2e2",
        green = "#8ae234",
        red = "#ef2929",
        yellow = "#fce94f",
        purple = "#ad7fa8",
        muted = "#8f8f8f",
      }

      local theme = {
        normal = {
          a = { fg = colors.bg, bg = colors.cyan, gui = "bold" },
          b = { fg = colors.fg, bg = colors.panel },
          c = { fg = colors.fg, bg = colors.bg },
        },
        insert = {
          a = { fg = colors.bg, bg = colors.green, gui = "bold" },
        },
        visual = {
          a = { fg = colors.bg, bg = colors.purple, gui = "bold" },
        },
        replace = {
          a = { fg = colors.bg, bg = colors.red, gui = "bold" },
        },
        command = {
          a = { fg = colors.bg, bg = colors.yellow, gui = "bold" },
        },
        inactive = {
          a = { fg = colors.muted, bg = colors.bg },
          b = { fg = colors.muted, bg = colors.bg },
          c = { fg = colors.muted, bg = colors.bg },
        },
      }

      return {
        options = {
          component_separators = "",
          section_separators = "",
          globalstatus = true,
          theme = theme,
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

  -- Add schemas for jsonls.
  {
    "b0o/SchemaStore.nvim",
    lazy = true,
    version = false,
  },

  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      opts.ensure_installed = opts.ensure_installed or {}
      vim.list_extend(opts.ensure_installed, {
        "vue",
        "css",
      })
    end,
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

      opts.servers.vtsls = vim.tbl_deep_extend("force", opts.servers.vtsls or {}, {
        filetypes = {
          "javascript",
          "javascriptreact",
          "javascript.jsx",
          "typescript",
          "typescriptreact",
          "typescript.tsx",
          "vue",
        },
        settings = {
          vtsls = {
            tsserver = {
              globalPlugins = {
                {
                  name = "@vue/typescript-plugin",
                  location = LazyVim.get_pkg_path("vue-language-server", "/node_modules/@vue/language-server"),
                  languages = { "vue" },
                  configNamespace = "typescript",
                  enableForWorkspaceTypeScriptVersions = true,
                },
              },
            },
          },
        },
      })

      opts.servers.vue_ls = vim.tbl_deep_extend("force", opts.servers.vue_ls or {}, {})
    end,
  },

  {
    "mason-org/mason-lspconfig.nvim",
    opts = function(_, opts)
      opts.ensure_installed = opts.ensure_installed or {}
      vim.list_extend(opts.ensure_installed, {
        "jsonls",
        "vue_ls",
        "vtsls",
      })
    end,
  },
}
