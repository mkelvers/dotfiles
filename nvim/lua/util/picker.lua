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
        -- Show the background picture, and dim files so folders stand out.
        wo = {
          winhighlight = "NormalFloat:Normal,SnacksPickerFile:SnacksPickerTreeFile",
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

-- Show the matching code first, with its file and line on the right.
function M.format_match(item, picker)
  if not item.line then
    return Snacks.picker.format.file(item, picker)
  end

  local highlight = Snacks.picker.highlight
  local indent = #item.line:match("^%s*")
  local row = {}

  -- The indent is cut off, so the matched columns move left with it.
  local positions = vim
    .iter(item.positions or {})
    :map(function(position)
      return position - indent
    end)
    :filter(function(position)
      return position > 0
    end)
    :totable()

  highlight.matches(row, positions)
  highlight.format(item, item.line:sub(indent + 1), row)
  table.insert(row, {
    col = 0,
    virt_text = {
      { "  " .. vim.fs.basename(item.file), "SnacksPickerComment" },
      { ":" .. item.pos[1] .. " ", "SnacksPickerDir" },
    },
    virt_text_pos = "right_align",
    hl_mode = "combine",
  })

  return row
end

-- Put a chevron after folder names, pointing down when they are open.
function M.format_tree(item, picker)
  local row = Snacks.picker.format.file(item, picker)

  if not item.dir then
    return row
  end

  for index, part in ipairs(row) do
    if part.field == "file" then
      table.insert(row, index + 1, {
        item.open and " " or " ",
        "SnacksPickerComment",
        virtual = true,
      })
      break
    end
  end

  return row
end

-- The preview is titled with the file name only, so give it the whole path.
function M.title_with_path(item)
  item.title = item.file
end

return M
