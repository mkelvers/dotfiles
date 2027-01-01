return {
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
          border = "padded",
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
            1,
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
        border = "padded",
        scrollbar = false,
      },
    },
    fuzzy = {
      implementation = "prefer_rust",
    },
  },
}
