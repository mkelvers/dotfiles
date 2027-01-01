return {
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
}
