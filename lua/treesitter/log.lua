-- Use wsdjeg/logger.nvim for logging
local ok, logger = pcall(require, 'logger')
if not ok then
  -- Fallback to simple logging if logger.nvim is not available
  logger = {
    debug = function(msg) vim.notify('[treesitter] DEBUG: ' .. msg, vim.log.levels.DEBUG) end,
    info = function(msg) vim.notify('[treesitter] INFO: ' .. msg, vim.log.levels.INFO) end,
    warn = function(msg) vim.notify('[treesitter] WARN: ' .. msg, vim.log.levels.WARN) end,
    error = function(msg) vim.notify('[treesitter] ERROR: ' .. msg, vim.log.levels.ERROR) end,
  }
end

local M = {}

---@param name string
---@return table
function M.new(name)
  local ok_mod, log = pcall(logger.derive, logger, name)
  if ok_mod then
    return log
  end
  -- Fallback: return a simple wrapper
  return {
    trace = function(self, msg, ...) logger.debug(string.format(msg, ...)) end,
    debug = function(self, msg, ...) logger.debug(string.format(msg, ...)) end,
    info = function(self, msg, ...) logger.info(string.format(msg, ...)) end,
    warn = function(self, msg, ...) logger.warn(string.format(msg, ...)) end,
    error = function(self, msg, ...) logger.error(string.format(msg, ...)) end,
  }
end

return M
