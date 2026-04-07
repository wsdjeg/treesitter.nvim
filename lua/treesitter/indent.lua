local M = {}
local log = require('treesitter.log').new('indent')

-- Indent query patterns
local default_indents = [[
[
  (list)
  (array)
  (tuple)
  (dictionary)
  (set)
  (pair)
  (parameters)
  (argument_list)
  (parenthesized_expression)
  (compound_statement)
  (block)
  (function_definition)
  (class_definition)
  (if_statement)
  (for_statement)
  (while_statement)
  (switch_statement)
  (case_statement)
  (try_statement)
  (catch_clause)
  (finally_clause)
  (import_statement)
  (import_from_statement)
  (export_statement)
  (with_statement)
  (match_statement)
  (case_clause)
] @indent

[
  (if_statement)
  (for_statement)
  (while_statement)
  (switch_statement)
  (try_statement)
  (with_statement)
  (match_statement)
] @extend

[
  (if_conditional)
  (for_in_clause)
  (while_statement)
  (switch_expression)
  (try_expression)
  (with_expression)
  (match_expression)
] @extend

[
  (else_clause)
  (elif_clause)
  (except_clause)
  (finally_clause)
] @dedent

[
  (end)
  "}"
  "]"
  ")"
] @dedent
]]

---@type table<string, string>
local queries = {}

---@param lang string
---@return string?
local function get_query(lang)
  if queries[lang] then
    return queries[lang]
  end
  local query_file = vim.fs.joinpath(vim.fn.stdpath('data'), 'site', 'queries', lang, 'indents.scm')
  local f = io.open(query_file, 'r')
  if f then
    queries[lang] = f:read('*a')
    f:close()
    return queries[lang]
  end
  return nil
end

---@param bufnr integer
---@param row integer
---@return integer
local function get_node_at_line(bufnr, row)
  local root = vim.treesitter.get_parser(bufnr):parse()[1]:root()
  local col = 0
  return root:descendant_for_range(row, col, row, col)
end

---@param node TSNode
---@param bufnr integer
---@param line integer
---@return integer
local function get_indent(node, bufnr, line)
  local start_row, start_col = node:start()
  local end_row = node:end_()
  local parent = node:parent()

  if not parent then
    return 0
  end

  -- Check if we're at the end of the node
  if line == end_row then
    -- At end of block, dedent
    return get_indent(parent, bufnr, start_row)
  end

  -- Inside a block
  if line > start_row and line < end_row then
    local base = get_indent(parent, bufnr, start_row)
    -- Indent one level
    return base + vim.bo[bufnr].shiftwidth
  end

  return get_indent(parent, bufnr, line)
end

---@param bufnr integer
---@return boolean
local function has_parser(bufnr)
  local ok = pcall(vim.treesitter.get_parser, bufnr)
  return ok
end

---@param bufnr integer
---@return integer
function M.get_indent(bufnr)
  bufnr = bufnr or 0
  if not has_parser(bufnr) then
    return -1
  end

  local line = vim.fn.line('.') - 1
  local node = get_node_at_line(bufnr, line)
  if not node then
    return 0
  end

  return get_indent(node, bufnr, line)
end

---@param bufnr integer
function M.attach(bufnr)
  bufnr = bufnr or 0
  vim.bo[bufnr].indentexpr = 'v:lua.require("treesitter.indent").get_indent()'
end

---@param bufnr integer
function M.detach(bufnr)
  bufnr = bufnr or 0
  vim.bo[bufnr].indentexpr = ''
end

return M
