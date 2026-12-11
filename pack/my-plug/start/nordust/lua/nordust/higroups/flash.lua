local M = {}

local C = require('nordust.colors')
local hl = require('nordust.utils').hl

M.get = function()
  if vim.o.background == 'light' then
    hl('FlashMatch', C.snow_0, C.flash_match_background, { underline = true })
    hl('FlashCurrent', C.accent_text, C.aurora_orange, { bold = true })
    hl('FlashLabel', C.snow_2, C.flash_label_background, { bold = true })
    return
  end

  hl('FlashMatch', C.frost_1_primary, '', { underline = true })
  hl('FlashCurrent', C.aurora_orange, '', { underline = true })
  hl('FlashLabel', C.snow_2, C.night_1, { bold = true })
end

return M
