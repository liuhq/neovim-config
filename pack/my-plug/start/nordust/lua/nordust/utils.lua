local M = {}

local module_dir = vim.fs.dirname(debug.getinfo(1, 'S').source:sub(2))

M.is_table = function(value)
  return type(value) == 'table'
end

M.is_string = function(value)
  return type(value) == 'string'
end

---@param group string highlight group name
---@param fg_or_link string|{link: (string|integer)} foreground color or link
---@param bg? string background color
---@param style? vim.api.keyset.highlight highlight style
M.hl = function(group, fg_or_link, bg, style)
  local color = {}

  if M.is_table(fg_or_link) then
    ---@cast fg_or_link {link: (string|integer)}
    color = fg_or_link
  else
    if M.is_string(fg_or_link) and fg_or_link ~= '' then
      ---@cast fg_or_link string
      color.fg = fg_or_link
    end

    if bg and bg ~= '' then
      color.bg = bg
    end
  end

  local _style = vim.tbl_deep_extend('keep', color, style or {})

  vim.api.nvim_set_hl(0, group, _style)
end

---Get modules relative to the loaded Nordust package
---@param target string module directory relative to this file
---@return string[] modules
M.get_modules = function(target)
  local files, groups = {}, {}
  local directory = vim.fs.joinpath(module_dir, target)
  for path, kind in vim.fs.dir(directory, { depth = 2, follow = true }) do
    if kind == 'file' or kind == 'link' then
      local module = path:match('^([^/]+)%.lua$')
      local group = path:match('^([^/]+)/init%.lua$')
      if module and module ~= 'init' then
        table.insert(files, module)
      elseif group then
        table.insert(groups, group)
      end
    end
  end

  table.sort(files)
  table.sort(groups)
  return vim.list_extend(files, groups)
end

return M
