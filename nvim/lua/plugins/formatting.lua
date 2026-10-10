return {
  {
    "stevearc/conform.nvim",
    opts = function(_, opts)
      local filetypes = {
        "javascript",
        "javascriptreact",
        "typescript",
        "typescriptreact",
        "vue",
        "svelte",
        "html",
        "css",
        "scss",
        "json",
        "jsonc",
        "yaml",
        "markdown",
        "markdown.mdx",
        "graphql",
      }

      for _, ft in ipairs(filetypes) do
        local fallback = opts.formatters_by_ft[ft]
        opts.formatters_by_ft[ft] = function(bufnr)
          local filename = vim.api.nvim_buf_get_name(bufnr)
          local config = vim.fs.find({ ".oxfmtrc.json", ".oxfmtrc.jsonc", "oxfmt.config.ts" }, {
            path = vim.fs.dirname(filename),
            upward = true,
          })[1]
          if config then
            return { "oxfmt", lsp_format = "never" }
          end
          return type(fallback) == "function" and fallback(bufnr) or fallback or {}
        end
      end
    end,
  },
}
