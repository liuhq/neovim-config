local M = {}

local C = require('nordust.colors')
local hl = require('nordust.utils').hl

M.get = function()
  hl('DapBreakpoint', C.aurora_red, '')
  hl('DapBreakpointCondition', C.aurora_yellow, '')
  hl('DapLogPoint', C.aurora_purple, '')
  hl('DapStopped', C.frost_1_primary, '')
  hl('DapStoppedLine', '', C.dap_stopped_background)
end

return M
