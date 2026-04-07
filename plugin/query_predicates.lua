-- Custom query predicates for treesitter

-- #has-ancestor? predicate
vim.treesitter.query.add_predicate('has-ancestor?', function(match, pattern, bufnr, pred)
  local node = match[pred[2]]
  if not node then
    return false
  end
  local ancestor_type = pred[3]
  local max_depth = tonumber(pred[4]) or 10

  local current = node:parent()
  local depth = 0
  while current and depth < max_depth do
    if current:type() == ancestor_type then
      return true
    end
    current = current:parent()
    depth = depth + 1
  end
  return false
end, true)

-- #has-parent? predicate
vim.treesitter.query.add_predicate('has-parent?', function(match, pattern, bufnr, pred)
  local node = match[pred[2]]
  if not node then
    return false
  end
  local parent = node:parent()
  if not parent then
    return false
  end
  local parent_type = pred[3]
  return parent:type() == parent_type
end, true)

-- #is? predicate - check node type
vim.treesitter.query.add_predicate('is?', function(match, pattern, bufnr, pred)
  local node = match[pred[2]]
  if not node then
    return false
  end
  local expected_type = pred[3]
  return node:type() == expected_type
end, true)

-- #is-not? predicate
vim.treesitter.query.add_predicate('is-not?', function(match, pattern, bufnr, pred)
  local node = match[pred[2]]
  if not node then
    return false
  end
  local expected_type = pred[3]
  return node:type() ~= expected_type
end, true)

-- #match? predicate - regex match on node text
vim.treesitter.query.add_predicate('match?', function(match, pattern, bufnr, pred)
  local node = match[pred[2]]
  if not node then
    return false
  end
  local regex = pred[3]
  local text = vim.treesitter.get_node_text(node, bufnr)
  return text:match(regex) ~= nil
end, true)

-- #not-match? predicate
vim.treesitter.query.add_predicate('not-match?', function(match, pattern, bufnr, pred)
  local node = match[pred[2]]
  if not node then
    return false
  end
  local regex = pred[3]
  local text = vim.treesitter.get_node_text(node, bufnr)
  return text:match(regex) == nil
end, true)

-- #lua-match? predicate - Lua pattern match
vim.treesitter.query.add_predicate('lua-match?', function(match, pattern, bufnr, pred)
  local node = match[pred[2]]
  if not node then
    return false
  end
  local pattern_str = pred[3]
  local text = vim.treesitter.get_node_text(node, bufnr)
  return text:match(pattern_str) ~= nil
end, true)

-- #contains? predicate - check if node contains text
vim.treesitter.query.add_predicate('contains?', function(match, pattern, bufnr, pred)
  local node = match[pred[2]]
  if not node then
    return false
  end
  local search_text = pred[3]
  local text = vim.treesitter.get_node_text(node, bufnr)
  return text:find(search_text, 1, true) ~= nil
end, true)

-- #has-type? predicate - alias for is?
vim.treesitter.query.add_predicate('has-type?', function(match, pattern, bufnr, pred)
  local node = match[pred[2]]
  if not node then
    return false
  end
  local expected_type = pred[3]
  return node:type() == expected_type
end, true)

-- #nth-sibling? predicate - check nth sibling
vim.treesitter.query.add_predicate('nth-sibling?', function(match, pattern, bufnr, pred)
  local node = match[pred[2]]
  if not node then
    return false
  end
  local n = tonumber(pred[3]) or 0
  local sibling_type = pred[4]

  local sibling = node
  for i = 1, math.abs(n) do
    if n > 0 then
      sibling = sibling:next_sibling()
    else
      sibling = sibling:prev_sibling()
    end
    if not sibling then
      return false
    end
  end

  if sibling_type then
    return sibling:type() == sibling_type
  end
  return true
end, true)

-- #at-start-of-line? predicate
vim.treesitter.query.add_predicate('at-start-of-line?', function(match, pattern, bufnr, pred)
  local node = match[pred[2]]
  if not node then
    return false
  end
  local row = node:start()
  local start_node = node
  while start_node do
    local parent = start_node:parent()
    if not parent or parent:start() ~= row then
      break
    end
    start_node = parent
  end
  local line_start = start_node:start()
  return line_start == row
end, true)

-- #at-end-of-line? predicate
vim.treesitter.query.add_predicate('at-end-of-line?', function(match, pattern, bufnr, pred)
  local node = match[pred[2]]
  if not node then
    return false
  end
  local row = node:end_()
  local end_node = node
  while end_node do
    local parent = end_node:parent()
    if not parent or parent:end_() ~= row then
      break
    end
    end_node = parent
  end
  local line_end = end_node:end_()
  return line_end == row
end, true)
