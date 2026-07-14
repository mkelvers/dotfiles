local M = {}

local modes = {
  {
    label = "Remove exact text only",
    kind = "literal",
  },
  {
    label = "Remove from text to end of line",
    kind = "to_eol",
  },
  {
    label = "Remove regular-expression match",
    kind = "regex",
  },
}

local function notify(message, level)
  vim.notify(message, level or vim.log.levels.INFO, {
    title = "Remove",
  })
end

local function project_root()
  local result = vim.system({ "git", "rev-parse", "--show-toplevel" }, { text = true }):wait()

  if result.code == 0 then
    return vim.trim(result.stdout)
  end

  return vim.fn.getcwd()
end

local function absolute_path(root, path)
  if path:sub(1, 1) == "/" then
    return vim.fs.normalize(path)
  end

  return vim.fs.normalize(root .. "/" .. path)
end

local function collect_matches(root, query, mode)
  local args = {
    "rg",
    "--json",
    "--line-number",
    "--column",
    "--color=never",
    "--no-config",
  }

  if mode.kind == "literal" or mode.kind == "to_eol" then
    table.insert(args, "--fixed-strings")
  end

  table.insert(args, "--")
  table.insert(args, query)
  table.insert(args, ".")

  local result = vim
    .system(args, {
      cwd = root,
      text = true,
    })
    :wait()

  -- Ripgrep uses exit code 1 when there simply are no matches.
  if result.code == 1 then
    return {}, {}, 0
  end

  if result.code ~= 0 then
    return nil, nil, nil, vim.trim(result.stderr or "ripgrep failed")
  end

  local edits_by_file = {}
  local quickfix_items = {}
  local total = 0

  for json_line in (result.stdout or ""):gmatch("[^\n]+") do
    json_line = json_line:gsub("\r$", "")

    local decoded_ok, event = pcall(vim.json.decode, json_line)

    if decoded_ok and event.type == "match" then
      local data = event.data
      local relative_path = data.path and data.path.text
      local line_text = data.lines and data.lines.text

      if relative_path and line_text and data.line_number then
        line_text = line_text:gsub("\r?\n$", "")

        local filename = absolute_path(root, relative_path)
        edits_by_file[filename] = edits_by_file[filename] or {}

        for _, submatch in ipairs(data.submatches or {}) do
          local start_col = submatch.start
          local end_col = submatch["end"]

          if mode.kind == "to_eol" then
            -- Include spaces or tabs immediately before the searched text.
            local text_before_match = line_text:sub(1, start_col)
            local whitespace_start = text_before_match:find("[ \t]*$")

            start_col = (whitespace_start or start_col + 1) - 1
            end_col = #line_text
          end

          -- Zero-width regex matches cannot meaningfully be removed.
          if end_col > start_col then
            local expected = line_text:sub(start_col + 1, end_col)

            table.insert(edits_by_file[filename], {
              row = data.line_number - 1,
              start_col = start_col,
              end_col = end_col,
              expected = expected,
            })

            table.insert(quickfix_items, {
              filename = filename,
              lnum = data.line_number,
              col = start_col + 1,
              text = line_text,
            })

            total = total + 1
          end

          -- One deletion from the first match through EOL is sufficient.
          if mode.kind == "to_eol" then
            break
          end
        end
      end
    end
  end

  return edits_by_file, quickfix_items, total
end

local function prepare_buffers(edits_by_file)
  local buffers = {}

  for filename, edits in pairs(edits_by_file) do
    local bufnr = vim.fn.bufnr(filename)

    if bufnr > 0 and vim.api.nvim_buf_is_loaded(bufnr) and vim.bo[bufnr].modified then
      return nil, "Unsaved changes in " .. filename
    end

    if bufnr < 1 then
      bufnr = vim.fn.bufadd(filename)
    end

    vim.fn.bufload(bufnr)

    if not vim.bo[bufnr].modifiable then
      return nil, "Buffer is not modifiable: " .. filename
    end

    -- Verify that files have not changed since ripgrep searched them.
    for _, edit in ipairs(edits) do
      local line = vim.api.nvim_buf_get_lines(bufnr, edit.row, edit.row + 1, false)[1]

      if not line then
        return nil, "File changed before replacement: " .. filename
      end

      local current_text = line:sub(edit.start_col + 1, edit.end_col)

      if current_text ~= edit.expected then
        return nil, "File changed before replacement: " .. filename
      end
    end

    buffers[filename] = bufnr
  end

  return buffers
end

local function apply_edits(edits_by_file)
  local buffers, preparation_error = prepare_buffers(edits_by_file)

  if not buffers then
    return false, preparation_error
  end

  for filename, edits in pairs(edits_by_file) do
    local bufnr = buffers[filename]

    -- Work from bottom to top so earlier positions remain valid.
    table.sort(edits, function(a, b)
      if a.row ~= b.row then
        return a.row > b.row
      end

      return a.start_col > b.start_col
    end)

    local success, error_message = pcall(vim.api.nvim_buf_call, bufnr, function()
      for index, edit in ipairs(edits) do
        if index > 1 then
          pcall(vim.cmd, "undojoin")
        end

        vim.api.nvim_buf_set_text(bufnr, edit.row, edit.start_col, edit.row, edit.end_col, {})
      end

      -- Avoid triggering format-on-save during a bulk cleanup.
      vim.cmd("silent noautocmd write")
    end)

    if not success then
      return false, string.format("Failed while editing %s: %s", filename, error_message)
    end
  end

  return true
end

function M.run()
  if vim.fn.executable("rg") ~= 1 then
    notify("ripgrep (`rg`) is not installed", vim.log.levels.ERROR)
    return
  end

  vim.ui.select(modes, {
    prompt = "What should be removed?",
    format_item = function(item)
      return item.label
    end,
  }, function(mode)
    if not mode then
      return
    end

    local input_prompt = mode.kind == "regex" and "Regular expression: " or "Text: "

    vim.ui.input({
      prompt = input_prompt,
    }, function(query)
      if not query or query == "" then
        return
      end

      local root = project_root()

      local edits, quickfix_items, total, search_error = collect_matches(root, query, mode)

      if search_error then
        notify(search_error, vim.log.levels.ERROR)
        return
      end

      if total == 0 then
        notify("No matches found")
        return
      end

      vim.fn.setqflist({}, " ", {
        title = "Project removal: " .. query,
        items = quickfix_items,
      })

      vim.cmd("copen")

      local file_count = vim.tbl_count(edits)
      local confirmation = string.format("Remove %d matches from %d files", total, file_count)

      vim.ui.select({
        confirmation,
        "Cancel and leave quickfix open",
      }, {
        prompt = "Confirm project-wide removal",
      }, function(choice)
        if choice ~= confirmation then
          return
        end

        local success, apply_error = apply_edits(edits)

        if not success then
          notify(apply_error, vim.log.levels.ERROR)
          return
        end

        vim.cmd("cclose")

        notify(string.format("Removed %d matches from %d files", total, file_count))
      end)
    end)
  end)
end

return M
