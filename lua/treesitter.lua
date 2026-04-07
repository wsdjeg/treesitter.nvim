local M = {}
local cfg = require('treesitter.config')
local install = require('treesitter.install')
local log = require('treesitter.log').new('main')

-- Track initialized buffers
local initialized = {} ---@type table<integer, boolean>

---@class TSMainSetupOptions: TSConfig

---@param opts TSMainSetupOptions?
function M.setup(opts)
  -- Setup config
  cfg.setup(opts)

  -- Add install directory to runtimepath
  local install_dir = cfg.get_install_dir('')
  vim.opt.rtp:append(install_dir)

  -- Setup autocmds
  local group = vim.api.nvim_create_augroup('treesitter.nvim', { clear = true })

  -- Auto-install parsers for current buffer
  vim.api.nvim_create_autocmd('FileType', {
    group = group,
    callback = function(args)
      local lang = vim.treesitter.language.get_lang(args.match) or args.match
      if not lang then
        return
      end

      local ok, _ = pcall(vim.treesitter.language.inspect, lang)
      if ok then
        -- Parser already loaded
        M.start(args.buf, lang)
      else
        -- Try to install
        if install.is_installed(lang) then
          -- Load from file
          local lib = install.get_parser_lib(lang)
          ok, _ = pcall(vim.treesitter.language.add, lang, lib)
          if ok then
            M.start(args.buf, lang)
          end
        end
      end
    end,
  })

  -- Cleanup on buffer delete
  vim.api.nvim_create_autocmd('BufDelete', {
    group = group,
    callback = function(args)
      initialized[args.buf] = nil
    end,
  })
end

---@param bufnr integer?
---@param lang string?
function M.start(bufnr, lang)
  bufnr = bufnr or 0
  if initialized[bufnr] then
    return
  end

  lang = lang or vim.treesitter.language.get_lang(vim.bo[bufnr].filetype) or vim.bo[bufnr].filetype
  if not lang then
    return
  end

  local ok, parser = pcall(vim.treesitter.get_parser, bufnr, lang)
  if not ok then
    return
  end

  -- Start highlighting
  vim.treesitter.start(bufnr, lang)

  -- Set up indent
  require('treesitter.indent').attach(bufnr)

  initialized[bufnr] = true
  log:debug('Started treesitter for buffer %d with lang %s', bufnr, lang)
end

---@param bufnr integer?
function M.stop(bufnr)
  bufnr = bufnr or 0
  vim.treesitter.stop(bufnr)
  require('treesitter.indent').detach(bufnr)
  initialized[bufnr] = nil
end

---@param lang string
function M.install(lang)
  return install.install(lang, { verbose = true })
end

---@param langs string[]|string?
---@param opts { force: boolean? }?
function M.install_all(langs, opts)
  opts = opts or {}
  return install.install_all(langs, { verbose = true, force = opts.force })
end

---@param lang string
function M.uninstall(lang)
  return install.uninstall(lang)
end

---@param langs string[]|string?
function M.update(langs)
  return install.update(langs)
end

---@return string[]
function M.get_installed()
  return cfg.get_installed()
end

---@return string[]
function M.get_available()
  return cfg.get_available()
end

---@param lang string
---@return boolean
function M.is_installed(lang)
  return install.is_installed(lang)
end

return M
