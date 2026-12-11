local base_color = {
  --- Polar Night ---
  nord0_gui = '#2E3440',
  nord1_gui = '#3B4252',
  nord2_gui = '#434C5E',
  nord3_gui = '#4C566A',
  nord3_gui_bright = '#616E88',

  --- Snow Storm ---
  nord4_gui = '#D8DEE9',
  nord5_gui = '#E5E9F0',
  nord6_gui = '#ECEFF4',

  --- Frost ---
  nord7_gui = '#8FBCBB',
  nord8_gui = '#88C0D0',
  nord9_gui = '#81A1C1',
  nord10_gui = '#5E81AC',

  --- Aurora ---
  nord11_gui = '#BF616A',
  nord12_gui = '#D08770',
  nord13_gui = '#EBCB8B',
  nord14_gui = '#A3BE8C',
  nord15_gui = '#B48EAD',
}

local dark = {
  base = '#242933',

  --- nord0
  night_0 = base_color.nord0_gui,
  --- nord1
  night_1 = base_color.nord1_gui,
  --- nord2
  night_2 = base_color.nord2_gui,
  --- nord3
  night_3 = base_color.nord3_gui,
  --- nord3_bright
  night_3_bright = base_color.nord3_gui_bright,

  --- nord4
  snow_0 = base_color.nord4_gui,
  --- nord5
  snow_1 = base_color.nord5_gui,
  --- nord6
  snow_2 = base_color.nord6_gui,

  --- nord7
  frost_0_secondary = base_color.nord7_gui,
  --- nord8
  frost_1_primary = base_color.nord8_gui,
  --- nord9
  frost_2 = base_color.nord9_gui,
  --- nord10
  frost_3 = base_color.nord10_gui,

  --- nord11
  aurora_red = base_color.nord11_gui,
  --- nord12
  aurora_orange = base_color.nord12_gui,
  --- nord13
  aurora_yellow = base_color.nord13_gui,
  --- nord14
  aurora_green = base_color.nord14_gui,
  --- nord15
  aurora_purple = base_color.nord15_gui,

  accent_text = base_color.nord6_gui,
  cursor_text = base_color.nord4_gui,
  separator = base_color.nord3_gui,
  visual_background = base_color.nord1_gui,
  panel = { bg = base_color.nord1_gui, selected = base_color.nord3_gui },
  bufferline_selected = { fg = base_color.nord8_gui, bg = base_color.nord1_gui },
  diff = {
    add = { line = '#2B3732', text = '#3E5847' },
    change = { line = '#2C3748', text = '#3C5371' },
    delete = { line = '#3C3038', text = '#60434F' },
  },
  dap_stopped_background = '#483C2E',
  terminal = {
    black = base_color.nord1_gui,
    white = base_color.nord5_gui,
    bright_black = base_color.nord3_gui,
    bright_white = base_color.nord6_gui,
  },
}

local light = {
  -- Snow Storm surfaces and Polar Night text follow Nord's bright-to-dark layout.
  base = base_color.nord6_gui,
  night_0 = base_color.nord5_gui,
  night_1 = base_color.nord5_gui,
  night_2 = base_color.nord3_gui_bright,
  night_3 = base_color.nord4_gui,
  night_3_bright = base_color.nord3_gui,
  snow_0 = base_color.nord0_gui,
  snow_1 = base_color.nord1_gui,
  snow_2 = dark.base,

  -- Darker shades of Frost and Aurora keep foregrounds readable on Snow Storm.
  frost_0_secondary = '#386663',
  frost_1_primary = '#315D75',
  frost_2 = '#435F83',
  frost_3 = '#3D5C87',
  aurora_red = '#8D3644',
  aurora_orange = '#854733',
  aurora_yellow = '#725311',
  aurora_green = '#4A642F',
  aurora_purple = '#794A74',

  accent_text = base_color.nord6_gui,
  cursor_text = base_color.nord6_gui,
  separator = '#7C899E',
  cursorline_background = '#D9E2EF',
  inactive_background = '#E0E5ED',
  visual_background = '#C3D6EA',
  panel = { bg = '#CFDBEA', selected = '#B6CAE2', border = '#556D8C' },
  bufferline_selected = { fg = base_color.nord0_gui, bg = '#C4D7E8', underline = '#3D5C87' },
  flash_match_background = '#B6CAE2',
  flash_label_background = base_color.nord13_gui,
  diff = {
    add = { line = '#DFEBDD', text = '#B9D2B3' },
    change = { line = '#DCE7F2', text = '#B8CDE5' },
    delete = { line = '#F1DFE2', text = '#E4BDC4' },
  },
  dap_stopped_background = '#EFDCB5',
  terminal = {
    black = base_color.nord0_gui,
    white = base_color.nord4_gui,
    bright_black = base_color.nord3_gui,
    bright_white = base_color.nord6_gui,
  },
}

-- Highlight modules keep the same reference when a colorscheme changes.
return setmetatable({}, {
  __index = function(_, key)
    local palette = vim.o.background == 'light' and light or dark
    return palette[key]
  end,
})
