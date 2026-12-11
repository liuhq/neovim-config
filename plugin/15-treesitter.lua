local windows = vim.fn.has('win32') == 1
local zig_arch = windows and jit and ({ x64 = 'x86_64', x86 = 'x86', arm64 = 'aarch64' })[jit.arch]
if zig_arch then
  local compiler_env = {
    CC = ('zig cc -target %s-windows-gnu -O2'):format(zig_arch),
    -- cc-rs would otherwise add the CLI's Windows MSVC target after our Zig arguments.
    CRATE_CC_NO_DEFAULTS = '1',
  }

  -- The installer has no compiler option. Scope the spawn override to its Lua module.
  package.preload['nvim-treesitter.install'] = function()
    local path = assert(vim.api.nvim_get_runtime_file('lua/nvim-treesitter/install.lua', false)[1])
    local installer_vim = setmetatable({
      system = function(cmd, opts, on_exit)
        if cmd[1] == 'tree-sitter' and cmd[2] == 'build' then
          local env = vim.tbl_extend('force', opts and opts.env or {}, compiler_env)
          opts = vim.tbl_extend('force', opts or {}, { env = env })
        end
        return vim.system(cmd, opts, on_exit)
      end,
    }, { __index = vim })
    local installer = assert(loadfile(path))
    return setfenv(installer, setmetatable({ vim = installer_vim }, { __index = _G }))()
  end
end

local function start_highlight(buf)
  local filetype = vim.bo[buf].filetype
  if filetype == '' or vim.api.nvim_buf_line_count(buf) > 10000 then
    return true
  end

  local lang = vim.treesitter.language.get_lang(filetype) or filetype
  if not vim.treesitter.language.add(lang) then
    return false
  end

  vim.treesitter.start(buf, lang)
  for _, win in ipairs(vim.fn.win_findbuf(buf)) do
    local options = vim.wo[win][0]
    if options.foldexpr ~= 'v:lua.vim.lsp.foldexpr()' then
      options.foldmethod = 'expr'
      options.foldexpr = 'v:lua.vim.treesitter.foldexpr()'
    end
  end
  vim.keymap.set('n', '<leader>fh', function()
    vim.treesitter.stop(buf)
  end, { desc = 'Stop TS highlight', buffer = buf })
  return true
end

local ts_group = vim.api.nvim_create_augroup('TSSetup', { clear = true })
local pending_buffers = {}
vim.api.nvim_create_autocmd('FileType', {
  group = ts_group,
  callback = function(evt)
    local ready = start_highlight(evt.buf)
    if pending_buffers then
      pending_buffers[evt.buf] = not ready or nil
    end
  end,
})

local function skip_install(message)
  pending_buffers = nil
  if message then
    vim.notify(message, vim.log.levels.WARN)
  end
end

local function parser_tool_error()
  local executables = { 'tree-sitter', 'curl', 'tar' }
  if windows then
    if not zig_arch then
      return 'Treesitter could not determine the Zig target for this Neovim build.'
    end
    table.insert(executables, 'zig')
  end
  local missing = vim.tbl_filter(function(name)
    return vim.fn.executable(name) == 0
  end, executables)
  if #missing > 0 then
    return 'Treesitter needs ' .. table.concat(missing, ', ') .. ' on PATH to build parsers.'
  end

  local minimum = windows and '0.27.0' or '0.26.1'
  local version = vim.version.parse(vim.fn.system({ 'tree-sitter', '--version' }))
  if not version or vim.version.lt(version, minimum) then
    return 'Treesitter needs tree-sitter CLI ' .. minimum .. ' or newer to build parsers.'
  end
end

local parser_queue = {}
local parser_task_running = false

local function run_parser_tasks()
  if parser_task_running or #parser_queue == 0 then
    return
  end

  local action = table.remove(parser_queue, 1)
  local installing = action == 'install'
  local function finish(err, success)
    parser_task_running = false
    if err or not success then
      vim.notify(err or ('Some Treesitter parsers could not be %s. See :TSLog.'):format(
        installing and 'installed' or 'updated'
      ), vim.log.levels.WARN)
    end
    if installing then
      local buffers = pending_buffers
      pending_buffers = nil
      for buf in pairs(buffers or {}) do
        if vim.api.nvim_buf_is_loaded(buf) then
          start_highlight(buf)
        end
      end
    end
    run_parser_tasks()
  end

  local tool_error = parser_tool_error()
  if tool_error then
    return finish(tool_error, false)
  end
  parser_task_running = true
  local ok, err = pcall(function()
    local treesitter = require('nvim-treesitter')
    local parsers = installing and 'all' or nil
    treesitter[action](parsers, { max_jobs = 4, summary = not installing }):await(vim.schedule_wrap(finish))
  end)
  if not ok then
    finish(tostring(err), false)
  end
end

local function queue_parser_task(action)
  if not vim.list_contains(parser_queue, action) then
    parser_queue[#parser_queue + 1] = action
  end
  run_parser_tasks()
end

vim.api.nvim_create_autocmd('PackChanged', {
  group = ts_group,
  callback = function(evt)
    local data = evt.data
    if not data or data.kind ~= 'update' or data.spec.name ~= 'nvim-treesitter' then
      return
    end
    vim.schedule(function()
      if not data.active then
        vim.cmd.packadd({ args = { 'nvim-treesitter' }, bang = true })
      end
      queue_parser_task('update')
    end)
  end,
})

vim.api.nvim_create_autocmd('VimEnter', {
  group = ts_group,
  once = true,
  callback = function()
    if #vim.api.nvim_list_uis() == 0 then
      return skip_install()
    end

    local ok, treesitter = pcall(require, 'nvim-treesitter')
    if not ok or type(treesitter.install) ~= 'function' then
      return skip_install('Treesitter needs the main branch. Run '
        .. ":lua vim.pack.update({'nvim-treesitter', 'nvim-treesitter-textobjects'}) and restart.")
    end

    local satisfied = {}
    for _, lang in ipairs(treesitter.get_installed()) do
      satisfied[lang] = true
    end
    -- :TSInstall all excludes parsers in upstream's unsupported tier (4).
    for _, lang in ipairs(treesitter.get_available(4)) do
      satisfied[lang] = true
    end
    local needs_parsers = vim.iter(treesitter.get_available()):any(function(lang)
      return not satisfied[lang]
    end)
    if not needs_parsers then
      return skip_install()
    end

    queue_parser_task('install')
  end,
})

---@diagnostic disable-next-line: missing-fields
require('nvim-ts-autotag').setup({
  opts = {
    enable_close = true,
    enable_rename = true,
    enable_close_on_slash = true,
  },
})

vim.keymap.set('n', 'zS', vim.show_pos, { desc = 'Inspect token' })
vim.keymap.set('n', 'zT', vim.treesitter.inspect_tree, { desc = 'Inspect token tree' })
