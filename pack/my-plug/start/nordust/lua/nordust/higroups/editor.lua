local M = {}

local C = require('nordust.colors')
local hl = require('nordust.utils').hl

M.get = function()
  local panel = C.panel
  local is_light = vim.o.background == 'light'
  local panel_style = is_light and { blend = 0 } or nil
  local menu_selection_fg = is_light and C.snow_0 or ''

  vim.g.terminal_color_0 = C.terminal.black
  vim.g.terminal_color_1 = C.aurora_red
  vim.g.terminal_color_2 = C.aurora_green
  vim.g.terminal_color_3 = C.aurora_yellow
  vim.g.terminal_color_4 = C.frost_2
  vim.g.terminal_color_5 = C.aurora_purple
  vim.g.terminal_color_6 = C.frost_1_primary
  vim.g.terminal_color_7 = C.terminal.white
  vim.g.terminal_color_8 = C.terminal.bright_black
  vim.g.terminal_color_9 = C.aurora_red
  vim.g.terminal_color_10 = C.aurora_green
  vim.g.terminal_color_11 = C.aurora_yellow
  vim.g.terminal_color_12 = C.frost_2
  vim.g.terminal_color_13 = C.aurora_purple
  vim.g.terminal_color_14 = C.frost_0_secondary
  vim.g.terminal_color_15 = C.terminal.bright_white

  --- syntax.txt ---
  hl('ColorColumn', '', C.night_0)
  hl('Conceal', '', '')
  hl('CurSearch', C.base, C.aurora_yellow)
  hl('Cursor', C.base, C.snow_0)
  hl('lCursor', C.night_0, C.snow_0)
  hl('CursorColumn', '', C.night_0)
  hl('CursorLine', '', C.cursorline_background or C.night_0)
  hl('Directory', C.frost_1_primary, '')
  hl('EndOfBuffer', C.night_0, '')
  hl('ErrorMsg', C.accent_text, C.aurora_red)
  hl('WinSeparator', C.separator, C.base)
  hl('Folded', C.frost_3, C.night_0, { bold = true })
  hl('FoldColumn', C.frost_3, is_light and '' or C.base)
  hl('SignColumn', C.night_2, is_light and '' or C.base)
  hl('IncSearch', C.accent_text, C.frost_3, { underline = true })
  hl('Substitute', C.base, C.frost_1_primary)
  hl('LineNr', C.night_3_bright, '')
  hl('CursorLineNr', C.base, C.frost_1_primary)
  hl('MatchParen', C.frost_1_primary, C.night_3)
  hl('ModeMsg', C.snow_0, '')
  hl('MoreMsg', C.frost_1_primary, '')
  hl('NonText', C.night_1, '')
  hl('Normal', C.snow_0, C.base)
  hl('NormalFloat', C.snow_0, panel.bg, panel_style)
  if is_light then
    hl('NormalNC', C.snow_0, C.inactive_background)
  else
    hl('NormalNC', { link = 'Normal' })
  end
  hl('Pmenu', { link = 'NormalFloat' })
  hl('PmenuSel', menu_selection_fg, panel.selected, panel_style)
  hl('PmenuExtraSel', menu_selection_fg, panel.selected, panel_style)
  if is_light then
    hl('FloatBorder', panel.border, panel.bg, panel_style)
    hl('FloatTitle', C.frost_3, panel.bg, panel_style)
    hl('PmenuSbar', '', panel.bg, panel_style)
    hl('PmenuThumb', '', panel.border, panel_style)
  else
    hl('PmenuSbar', C.night_3_bright, C.night_0)
    hl('PmenuThumb', C.frost_1_primary, C.night_3_bright)
  end
  hl('PmenuMatch', C.snow_2, '', { bold = true })
  hl('PmenuMatchSel', '', '', { bold = true })
  hl('Question', C.snow_0, '')
  hl('QuickFixLine', C.aurora_yellow, '')
  hl('Search', C.base, C.frost_1_primary)
  hl('SpecialKey', C.night_2, '')
  hl('SpellBad', C.aurora_red, '', { undercurl = true, sp = C.aurora_red })
  hl('SpellCap', C.aurora_yellow, '', { undercurl = true, sp = C.aurora_yellow })
  hl('SpellLocal', C.snow_1, '', { undercurl = true, sp = C.snow_1 })
  hl('SpellRare', C.snow_2, '', { undercurl = true, sp = C.snow_2 })
  hl('StatusLine', C.frost_1_primary, C.night_0)
  hl('StatusLineNC', { link = 'StatusLine' })
  hl('StatusLineTerm', { link = 'StatusLine' })
  hl('StatusLineTermNC', { link = 'StatusLine' })
  hl('TabLine', C.night_3_bright, C.night_0)
  hl('TabLineFill', C.night_3_bright, C.night_0)
  hl('TabLineSel', C.frost_1_primary, C.night_3)
  hl('Title', C.snow_0, '')
  hl('Visual', '', C.visual_background)
  hl('VisualNOS', '', C.visual_background)
  hl('WarningMsg', C.base, C.aurora_yellow)
  hl('Whitespace', '', C.night_1)
  hl('WildMenu', { link = 'PmenuSel' })
  hl('WinBar', C.night_3_bright, C.night_0)
  hl('WinBarNC', { link = 'WinBar' })

  --- options.txt:3081 ---
  hl('iCursor', C.cursor_text, C.night_3_bright)

  --- diagnostic.txt ---
  hl('DiagnosticError', C.aurora_red, '')
  hl('DiagnosticWarn', C.aurora_yellow, '')
  hl('DiagnosticInfo', C.frost_1_primary, '')
  hl('DiagnosticHint', C.frost_3, '')
  hl('DiagnosticOk', C.aurora_green, '')
  hl('DiagnosticVirtualTextError', C.aurora_red, C.night_0)
  hl('DiagnosticVirtualTextWarn', C.aurora_yellow, C.night_0)
  hl('DiagnosticVirtualTextInfo', C.frost_1_primary, C.night_0)
  hl('DiagnosticVirtualTextHint', C.frost_3, C.night_0)
  hl('DiagnosticVirtualTextOk', C.aurora_green, C.night_0)
  hl('DiagnosticUnderlineError', '', '', { undercurl = true, sp = C.aurora_red })
  hl('DiagnosticUnderlineWarn', '', '', { undercurl = true, sp = C.aurora_yellow })
  hl('DiagnosticUnderlineInfo', '', '', { undercurl = true, sp = C.frost_1_primary })
  hl('DiagnosticUnderlineHint', '', '', { undercurl = true, sp = C.frost_3 })
  hl('DiagnosticUnderlineOk', '', '', { undercurl = true, sp = C.aurora_green })
  hl('DiagnosticDeprecated', { link = 'Deprecated' })
end

return M
