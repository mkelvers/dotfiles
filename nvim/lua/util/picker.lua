local M = {}

local results = {
  box = "vertical",
  border = "solid",
  title = "{flags}",
  title_pos = "right",
  {
    win = "input",
    height = 1,
    border = "bottom",
  },
  {
    win = "list",
    border = "none",
  },
}

local preview = {
  win = "preview",
  width = 0.52,
  border = "solid",
  title = "{preview}",
  title_pos = "left",
}

M.layouts = {
  list = {
    hidden = { "preview" },
    layout = {
      box = "horizontal",
      width = 0.5,
      min_width = 72,
      max_width = 96,
      height = 0.5,
      border = "none",
      backdrop = false,
      results,
      preview,
    },
  },
  panel = {
    layout = {
      box = "horizontal",
      width = 0.84,
      min_width = 110,
      height = 0.76,
      border = "none",
      backdrop = false,
      results,
      preview,
    },
  },
  sidebar = {
    hidden = { "input", "preview" },
    layout = {
      box = "vertical",
      position = "left",
      width = 34,
      min_width = 34,
      max_width = 40,
      height = 0,
      border = "none",
      backdrop = false,
      {
        win = "input",
        height = 1,
        border = "solid",
        title = "{flags}",
        title_pos = "right",
      },
      {
        win = "list",
        border = "none",
        -- Show the background picture, unlike the floating pickers.
        wo = {
          winhighlight = "NormalFloat:Normal",
        },
      },
      {
        win = "preview",
        height = 0.4,
        border = "top",
        title = "{preview}",
      },
    },
  },
}

return M
