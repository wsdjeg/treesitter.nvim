# treesitter.nvim

A minimalist tree-sitter plugin for Neovim 0.10+.

## Features

- Install/Update/Uninstall tree-sitter parsers
- Automatic parser installation for file types
- Indentation support

## Requirements

- Neovim 0.10+
- Git
- C compiler (gcc, clang, or cc)

## Installation

Using lazy.nvim:
```lua
{
  'wsdjeg/treesitter.nvim',
  dependencies = {
    'wsdjeg/logger.nvim',
    'wsdjeg/job.nvim',
  },
  config = function()
    require('treesitter').setup()
  end
}
```

Using packer.nvim:
```lua
use {
  'wsdjeg/treesitter.nvim',
  requires = {
    'wsdjeg/logger.nvim',
    'wsdjeg/job.nvim',
  },
  config = function()
    require('treesitter').setup()
  end
}
```

## Configuration

```lua
require('treesitter').setup({
  install_dir = vim.fn.stdpath('data') .. '/site', -- default
})
```

## Commands

| Command | Description |
|---------|-------------|
| `:TSInstall [langs...]` | Install parsers (use `!` to force reinstall) |
| `:TSInstall all` | Install all available parsers |
| `:TSUninstall <langs...>` | Uninstall parsers |
| `:TSUpdate [langs...]` | Update parsers (defaults to all installed) |
| `:TSStatus` | Show installed parsers |
| `:TSStart [lang]` | Start treesitter for current buffer |
| `:TSStop` | Stop treesitter for current buffer |

## API

```lua
local treesitter = require('treesitter')

-- Setup
treesitter.setup({ install_dir = '...' })

-- Install
treesitter.install('lua')               -- Install lua parser
treesitter.install_all({ 'lua', 'python' }) -- Install multiple
treesitter.install_all('all')            -- Install all

-- Update
treesitter.update()                      -- Update all installed
treesitter.update({ 'lua', 'python' })   -- Update specific

-- Uninstall
treesitter.uninstall('lua')

-- Query
treesitter.get_installed()              -- Get list of installed parsers
treesitter.get_available()              -- Get list of available parsers
treesitter.is_installed('lua')          -- Check if parser is installed

-- Buffer control
treesitter.start(0, 'lua')              -- Start for buffer
treesitter.stop(0)                      -- Stop for buffer
```

## Parser Tiers

Parsers are organized by stability:

1. **Tier 1** - Stable, fully supported
2. **Tier 2** - Most parsers, actively maintained
3. **Tier 3** - Unmaintained parsers
4. **Tier 4** - Unsupported/experimental

## Adding Custom Parsers

You can add custom parsers by extending the parsers table:

```lua
local parsers = require('treesitter.parsers')
parsers.my_lang = {
  install_info = {
    url = 'https://github.com/user/tree-sitter-my-lang',
    revision = 'v1.0.0', -- optional
    branch = 'main', -- optional, default: main
    location = 'tree-sitter', -- optional, for monorepos
  },
  tier = 2,
  maintainers = { '@username' },
}
```

## Dependencies

- [logger.nvim](https://github.com/wsdjeg/logger.nvim) - Runtime logging
- [job.nvim](https://github.com/wsdjeg/job.nvim) - Job management
## License

GPL-3.0
