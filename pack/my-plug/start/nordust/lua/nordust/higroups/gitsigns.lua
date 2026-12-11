local M = {}

local C = require('nordust.colors')
local hl = require('nordust.utils').hl

M.get = function()
  hl('GitSignsAdd', { link = 'Added' })
  hl('GitSignsChange', { link = 'Changed' })
  hl('GitSignsDelete', { link = 'Removed' })

  hl('GitSignsAddPreview', { link = 'DiffAdd' })
  hl('GitSignsDeletePreview', { link = 'DiffDelete' })
  hl('GitSignsAddInline', { link = 'DiffTextAdd' })
  hl('GitSignsChangeInline', { link = 'DiffText' })
  hl('GitSignsDeleteInline', C.snow_0, C.diff.delete.text)

  hl('GitSignsAddLnInline', { link = 'GitSignsAddInline' })
  hl('GitSignsChangeLnInline', { link = 'GitSignsChangeInline' })
  hl('GitSignsDeleteLnInline', { link = 'GitSignsDeleteInline' })

  hl('GitSignsDeleteVirtLn', { link = 'DiffDelete' })
  hl('GitSignsDeleteVirtLnInLine', { link = 'GitSignsDeleteInline' })
end

return M
