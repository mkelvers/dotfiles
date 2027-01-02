return {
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

      opts.diagnostics.virtual_text = {
        current_line = true,
        prefix = "",
        spacing = 2,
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
    end,
  },

  {
    "mason-org/mason-lspconfig.nvim",
    opts = function(_, opts)
      opts.ensure_installed = opts.ensure_installed or {}
      vim.list_extend(opts.ensure_installed, {
        "jsonls",
        "vtsls",
      })
    end,
  },
}
