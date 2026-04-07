local M = {}

function M.install(args)
  local langs = args.fargs
  if #langs == 0 then
    langs = 'all'
  end
  require('treesitter').install_all(langs, { force = args.bang })
end

function M.uninstall(args)
  local langs = args.fargs
  for _, lang in ipairs(langs) do
    require('treesitter').uninstall(lang)
  end
end

function M.update(args)
  local langs = args.fargs
  if #langs == 0 then
    langs = nil
  end
  require('treesitter').update(langs)
end

function M.status()
  local installed = require('treesitter').get_installed()
  local available = require('treesitter').get_available()
  print('Installed parsers: ' .. #installed .. '/' .. #available)
  print('Installed: ' .. table.concat(installed, ', '))
end

function M.start(args)
  local bufnr = args.buf or 0
  local lang = args.fargs[1]
  require('treesitter').start(bufnr, lang)
end

function M.stop(args)
  local bufnr = args.buf or 0
  require('treesitter').stop(bufnr)
end

vim.api.nvim_create_user_command('TSInstall', M.install, {
  bang = true,
  nargs = '*',
  desc = 'Install tree-sitter parsers',
  complete = function(_, cmdline, _)
    local available = require('treesitter').get_available()
    return vim.tbl_filter(function(v)
      return cmdline:match(v) == nil
    end, available)
  end,
})

vim.api.nvim_create_user_command('TSUninstall', M.uninstall, {
  nargs = '+',
  desc = 'Uninstall tree-sitter parsers',
  complete = function(_, _, _)
    return require('treesitter').get_installed()
  end,
})

vim.api.nvim_create_user_command('TSUpdate', M.update, {
  nargs = '*',
  desc = 'Update tree-sitter parsers',
  complete = function(_, cmdline, _)
    local installed = require('treesitter').get_installed()
    return vim.tbl_filter(function(v)
      return cmdline:match(v) == nil
    end, installed)
  end,
})

vim.api.nvim_create_user_command('TSStatus', M.status, {
  desc = 'Show treesitter status',
})

vim.api.nvim_create_user_command('TSStart', M.start, {
  nargs = '?',
  desc = 'Start treesitter for buffer',
})

vim.api.nvim_create_user_command('TSStop', M.stop, {
  desc = 'Stop treesitter for buffer',
})

return M
