local M = {}
local cfg = require('treesitter.config')
local log = require('treesitter.log').new('install')
local parsers = require('treesitter.parsers')
local job = require('job')

-- C compiler detection
---@return string
local function get_cc()
  return vim.env.CC or vim.uv.os_getenv('CC') or 'cc'
end

---@param path string
---@return boolean
local function dir_exists(path)
  return vim.uv.fs_stat(path) ~= nil
end

---@param path string
---@return boolean
local function file_exists(path)
  local stat = vim.uv.fs_stat(path)
  return stat ~= nil and stat.type == 'file'
end

---@param path string
---@return boolean
local function rm_dir(path)
  if not dir_exists(path) then
    return true
  end
  return vim.fn.delete(path, 'rf') == 0
end

---@param lang string
---@return string
local function get_lib_name(lang)
  return vim.fn.fnamemodify('parser.' .. lang .. '.so', ':p')
end

---@param lang string
---@return string
function M.get_parser_lib(lang)
  local install_dir = cfg.get_install_dir('parser')
  return vim.fs.joinpath(install_dir, get_lib_name(lang))
end

---@param lang string
---@return boolean
function M.is_installed(lang)
  local lib_path = M.get_parser_lib(lang)
  return file_exists(lib_path)
end

---@param lang string
---@return string
local function get_compile_location(lang)
  local cache_dir = vim.fs.joinpath(vim.fn.stdpath('cache'), 'treesitter', lang)
  if not dir_exists(cache_dir) then
    vim.fn.mkdir(cache_dir, 'p')
  end
  return cache_dir
end

---@param lang string
---@param parser ParserInfo
---@return string
local function get_src_dir(lang, parser)
  local install_info = parser.install_info
  if install_info.path then
    return install_info.path
  end
  return get_compile_location(lang)
end

---@param src string
---@param lang string
---@param parser ParserInfo
---@return string
local function get_parser_src_dir(src, lang, parser)
  local install_info = parser.install_info
  local location = install_info.location
  if location then
    return vim.fs.joinpath(src, location, 'src')
  end
  return vim.fs.joinpath(src, 'src')
end

---Synchronous job execution using job.nvim
---@param cmd string[]|string
---@param opts table?
---@return { code: integer, stdout: string, stderr: string }
local function system_sync(cmd, opts)
  opts = opts or {}
  local stdout_data = {}
  local stderr_data = {}
  local exit_code = -1
  local done = false

  local jobid = job.start(cmd, {
    cwd = opts.cwd,
    timeout = opts.timeout and math.floor(opts.timeout / 1000) or nil, -- convert ms to seconds
    on_stdout = function(id, data)
      for _, line in ipairs(data) do
        if line ~= '' then
          table.insert(stdout_data, line)
        end
      end
    end,
    on_stderr = function(id, data)
      for _, line in ipairs(data) do
        if line ~= '' then
          table.insert(stderr_data, line)
        end
      end
    end,
    on_exit = function(id, code, signal)
      exit_code = code
      done = true
    end,
  })

  if jobid <= 0 then
    return { code = -1, stdout = '', stderr = 'Failed to start job' }
  end

  -- Wait for completion
  if opts.timeout then
    job.wait(jobid, opts.timeout)
  else
    while not done do
      vim.wait(10)
    end
  end

  return {
    code = exit_code,
    stdout = table.concat(stdout_data, '\n'),
    stderr = table.concat(stderr_data, '\n'),
  }
end

---@param lang string
---@param parser ParserInfo
---@return boolean
local function clone_repo(lang, parser)
  local install_info = parser.install_info
  if install_info.path then
    return true
  end

  local src = get_src_dir(lang, parser)
  if not dir_exists(src) then
    vim.fn.mkdir(src, 'p')
  end

  local url = install_info.url
  local branch = install_info.branch or 'main'
  local revision = install_info.revision

  local cmd = { 'git', 'clone', '--depth', '1', '--branch', branch, url, src }
  log:info('Cloning %s from %s', lang, url)

  local result = system_sync(cmd, { timeout = 60000 })
  if result.code ~= 0 then
    log:error('Failed to clone %s: %s', lang, result.stderr)
    return false
  end

  if revision then
    cmd = { 'git', 'checkout', revision }
    result = system_sync(cmd, { cwd = src, timeout = 30000 })
    if result.code ~= 0 then
      log:warn('Failed to checkout revision %s for %s', revision, lang)
    end
  end

  return true
end

---@param lang string
---@param parser ParserInfo
---@return boolean
local function compile_parser(lang, parser)
  local src = get_src_dir(lang, parser)
  local parser_src = get_parser_src_dir(src, lang, parser)
  local scanner_src = vim.fs.joinpath(parser_src, 'scanner.c')

  local cc = get_cc()
  local parser_lib = M.get_parser_lib(lang)
  local install_dir = cfg.get_install_dir('parser')

  -- Find parser source
  local parser_c = vim.fs.joinpath(parser_src, 'parser.c')
  if not file_exists(parser_c) then
    parser_c = vim.fs.joinpath(parser_src, 'grammar.json')
    if file_exists(parser_c) then
      -- Need to generate from grammar.json
      local generate = parser.install_info.generate
        or parser.install_info.generate_from_json
      if generate then
        log:info('Generating parser from grammar.json for %s', lang)
        local result = system_sync({ 'tree-sitter', 'generate' }, { cwd = parser_src, timeout = 60000 })
        if result.code ~= 0 then
          log:error('Failed to generate parser for %s: %s', lang, result.stderr)
          return false
        end
        parser_c = vim.fs.joinpath(parser_src, 'parser.c')
      end
    end
  end

  if not file_exists(parser_c) then
    log:error('Parser source not found for %s', lang)
    return false
  end

  -- Compile
  local compile_args = { cc, '-o', parser_lib, '-shared', '-fPIC', '-I', parser_src, '-I', src }
  if file_exists(scanner_src) then
    table.insert(compile_args, scanner_src)
  end
  table.insert(compile_args, parser_c)

  log:info('Compiling %s', lang)
  local result = system_sync(compile_args, { timeout = 120000 })
  if result.code ~= 0 then
    log:error('Failed to compile %s: %s', lang, result.stderr)
    return false
  end

  log:info('Successfully installed %s', lang)
  return true
end

---@param lang string
---@param parser ParserInfo
---@param query_dir string
---@return boolean
local function install_queries(lang, parser, query_dir)
  local src = get_src_dir(lang, parser)
  local queries_src = vim.fs.joinpath(src, 'queries')
  if not dir_exists(queries_src) then
    return true
  end

  local queries_dest = vim.fs.joinpath(cfg.get_install_dir('queries'), lang)
  rm_dir(queries_dest)
  vim.fn.mkdir(queries_dest, 'p')

  local files = vim.fs.dir(queries_src)
  for file, type in files do
    if type == 'file' and file:match('%.scm$') then
      local src_file = vim.fs.joinpath(queries_src, file)
      local dest_file = vim.fs.joinpath(queries_dest, file)
      vim.fn.copy(src_file, dest_file)
    end
  end

  return true
end

---@param lang string
---@param opts { verbose: boolean?, force: boolean? }?
---@return boolean
function M.install(lang, opts)
  opts = opts or {}
  local parser = parsers[lang]
  if not parser then
    log:error('Parser not found for %s', lang)
    return false
  end

  -- Skip if already installed
  if not opts.force and M.is_installed(lang) then
    if opts.verbose then
      log:info('%s is already installed', lang)
    end
    return true
  end

  -- Clone repository
  if not clone_repo(lang, parser) then
    return false
  end

  -- Compile parser
  if not compile_parser(lang, parser) then
    return false
  end

  -- Install queries
  if not install_queries(lang, parser, cfg.get_install_dir('queries')) then
    log:warn('Failed to install queries for %s', lang)
  end

  return true
end

---@param langs string[]|string?
---@param opts { verbose: boolean?, force: boolean? }?
function M.install_all(langs, opts)
  opts = opts or {}
  langs = cfg.norm_languages(langs, { unsupported = true })
  if #langs == 0 then
    langs = cfg.norm_languages('all', { unsupported = true })
  end

  local installed = 0
  local failed = {}

  for _, lang in ipairs(langs) do
    if M.install(lang, opts) then
      installed = installed + 1
    else
      table.insert(failed, lang)
    end
  end

  if #failed > 0 then
    log:error('Failed to install: %s', table.concat(failed, ', '))
  end

  return installed, failed
end

---@param lang string
---@return boolean
function M.uninstall(lang)
  local parser_lib = M.get_parser_lib(lang)
  if file_exists(parser_lib) then
    vim.fn.delete(parser_lib)
  end

  local query_dir = vim.fs.joinpath(cfg.get_install_dir('queries'), lang)
  rm_dir(query_dir)

  log:info('Uninstalled %s', lang)
  return true
end

---@param langs string[]|string?
function M.update(langs)
  langs = cfg.norm_languages(langs, { missing = true })
  for _, lang in ipairs(langs) do
    M.install(lang, { force = true })
  end
end

return M
