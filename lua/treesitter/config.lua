local M = {}

---@class TSConfig
---@field install_dir string

---@type TSConfig
local config = {
  install_dir = vim.fs.joinpath(vim.fn.stdpath('data') --[[@as string]], 'site'),
}

---Setup call for users to override configuration.
---@param user_data TSConfig?
function M.setup(user_data)
  if user_data then
    if user_data.install_dir then
      user_data.install_dir = vim.fs.normalize(user_data.install_dir)
      vim.o.rtp = user_data.install_dir .. ',' .. vim.o.rtp
    end
    config = vim.tbl_deep_extend('force', config, user_data)
  end
end

---Returns the install path for parsers, parser info, and queries.
---@param dir_name string
---@return string
function M.get_install_dir(dir_name)
  local dir = vim.fs.joinpath(config.install_dir, dir_name)
  if not vim.uv.fs_stat(dir) then
    vim.fn.mkdir(dir, 'p', '0755')
  end
  return dir
end

---@param type 'queries'|'parsers'?
---@return string[]
function M.get_installed(type)
  local installed = {} --- @type table<string, boolean>
  if not (type and type == 'parsers') then
    for f in vim.fs.dir(M.get_install_dir('queries')) do
      installed[f] = true
    end
  end
  if not (type and type == 'queries') then
    for f in vim.fs.dir(M.get_install_dir('parser')) do
      installed[vim.fn.fnamemodify(f, ':r')] = true
    end
  end
  return vim.tbl_keys(installed)
end

---Get a list of all available parsers
---@param tier integer?
---@return string[]
function M.get_available(tier)
  vim.api.nvim_exec_autocmds('User', { pattern = 'TSUpdate' })
  local parsers = require('treesitter.parsers')
  local languages = vim.tbl_keys(parsers)
  table.sort(languages)
  if tier then
    languages = vim.tbl_filter(function(p)
      return parsers[p] ~= nil and parsers[p].tier == tier
    end, languages)
  end
  return languages
end

---@param languages string[]|string?
---@param skip { missing: boolean?, unsupported: boolean?, installed: boolean?, dependencies: boolean? }?
---@return string[]
function M.norm_languages(languages, skip)
  if not languages then
    return {}
  elseif type(languages) == 'string' then
    languages = { languages }
  end

  if vim.list_contains(languages, 'all') then
    if skip and skip.missing then
      return M.get_installed()
    end
    languages = M.get_available()
  end

  if skip and skip.installed then
    local installed = M.get_installed()
    languages = vim.tbl_filter(function(v)
      return not vim.list_contains(installed, v)
    end, languages)
  end

  if skip and skip.missing then
    local installed = M.get_installed()
    languages = vim.tbl_filter(function(v)
      return vim.list_contains(installed, v)
    end, languages)
  end

  local parsers = require('treesitter.parsers')
  languages = vim.tbl_filter(function(v)
    if parsers[v] ~= nil then
      return true
    else
      return false
    end
  end, languages)

  if skip and skip.unsupported then
    languages = vim.tbl_filter(function(v)
      return not (parsers[v] and parsers[v].tier and parsers[v].tier == 4)
    end, languages)
  end

  if not (skip and skip.dependencies) then
    for _, lang in pairs(languages) do
      if parsers[lang] and parsers[lang].requires then
        vim.list_extend(languages, parsers[lang].requires)
      end
    end
  end

  return vim.list.unique(languages)
end

return M
