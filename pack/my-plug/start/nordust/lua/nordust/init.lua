local M = {}

local get_modules = require('nordust.utils').get_modules

M.setup = function(background)
  background = background or 'dark'
  -- Changing 'background' can reload a previously named colorscheme.
  vim.g.colors_name = nil
  vim.o.background = background
  vim.cmd.highlight('clear')

  local higroup_files = get_modules('higroups')
  for _, group in ipairs(higroup_files) do
    --- disable a highlight by add a prefix '_' for file name
    if group:sub(1, 1) ~= '_' then
      require('nordust.higroups.' .. group).get()
    end
  end
  vim.g.colors_name = background == 'light' and 'nordust-light' or 'nordust'
end

return M
