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

  -- Add schemas for jsonls.
  {
    "b0o/SchemaStore.nvim",
    lazy = true,
    version = false,
  },

  {
    "nvim-treesitter/nvim-treesitter",
    -- Svelte parser with {@attach} support until tree-sitter-grammars/tree-sitter-svelte#20 is merged.
    init = function()
      vim.api.nvim_create_autocmd("User", {
        pattern = "TSUpdate",
        callback = function()
          require("nvim-treesitter.parsers").svelte.install_info = {
            url = "https://github.com/m4rch3n1ng/tree-sitter-svelte",
            revision = "c2457b99a5b8ee38e14928dceeb246a61c097b77",
          }
        end,
      })
    end,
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
      -- Use vtsls; tsgo requires a workspace TypeScript installation.
      for _, server in ipairs({ "tsserver", "ts_ls", "tsgo" }) do
        opts.servers[server] = { enabled = false }
      end
      opts.servers.jsonls = {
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
        enabled = true,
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
            typescript = {
              globalTsdk = vim.fn.stdpath("data")
                .. "/mason/packages/typescript-language-server/node_modules/typescript/lib",
            },
          },
        },
      })

      LazyVim.extend(opts.servers.vtsls, "settings.vtsls.tsserver.globalPlugins", {
        {
          name = "@vue/typescript-plugin",
          location = LazyVim.get_pkg_path("vue-language-server", "/node_modules/@vue/language-server"),
          languages = { "vue" },
          configNamespace = "typescript",
          enableForWorkspaceTypeScriptVersions = true,
        },
      })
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
