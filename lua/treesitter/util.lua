local M = {}

---@param path string
---@return string?
function M.read_file(path)
  local file = io.open(path, 'r')
  if not file then
    return nil
  end
  local content = file:read('*a')
  file:close()
  return content
end

---@param path string
---@param content string
---@return boolean
function M.write_file(path, content)
  local file = io.open(path, 'w')
  if not file then
    return false
  end
  file:write(content)
  file:close()
  return true
end

return M
