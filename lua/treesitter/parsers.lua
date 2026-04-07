---@type table<string, ParserInfo>
local M = {}

---@class InstallInfo
---@field url string
---@field revision string?
---@field branch string?
---@field location string?
---@field path string? -- local path for development
---@field generate boolean?
---@field generate_from_json boolean?
---@field queries string?

---@class ParserInfo
---@field install_info InstallInfo
---@field maintainers string[]?
---@field tier integer
---@field requires string[]?
---@field filetype string?
---@field readme_note string?

-- Tier 1: Stable parsers (fully supported)
M.desktop = {
  install_info = {
    revision = 'v1.1.1',
    url = 'https://github.com/ValdezFOmar/tree-sitter-desktop',
  },
  maintainers = { '@ValdezFOmar' },
  tier = 1,
}

M.editorconfig = {
  install_info = {
    revision = 'v2.0.0',
    url = 'https://github.com/ValdezFOmar/tree-sitter-editorconfig',
  },
  maintainers = { '@ValdezFOmar' },
  tier = 1,
}

M.inko = {
  install_info = {
    revision = 'v0.5.1',
    url = 'https://github.com/inko-lang/tree-sitter-inko',
  },
  maintainers = { '@yorickpeterse' },
  tier = 1,
}

M.jjdescription = {
  install_info = {
    revision = 'v1.0.3',
    url = 'https://github.com/ribru17/tree-sitter-jjdescription',
  },
  maintainers = { '@ribru17' },
  tier = 1,
}

M.python = {
  install_info = {
    revision = 'v0.25.0',
    url = 'https://github.com/tree-sitter/tree-sitter-python',
  },
  maintainers = { '@stsewd', '@theHamsta' },
  tier = 1,
}

M.wit = {
  install_info = {
    revision = 'v1.3.0',
    url = 'https://github.com/bytecodealliance/tree-sitter-wit',
  },
  maintainers = { '@mkatychev' },
  tier = 1,
}

M.xresources = {
  install_info = {
    revision = 'v1.0.0',
    url = 'https://github.com/ValdezFOmar/tree-sitter-xresources',
  },
  maintainers = { '@ValdezFOmar' },
  tier = 1,
}

-- Tier 2: Most parsers
M.lua = {
  install_info = {
    revision = '10fe0054734eec83049514ea2e718b2a56acd0c9',
    url = 'https://github.com/tree-sitter-grammars/tree-sitter-lua',
  },
  maintainers = { '@muniftanjim' },
  tier = 2,
}

M.luadoc = {
  install_info = {
    revision = '873612aadd3f684dd4e631bdf42ea8990c57634e',
    url = 'https://github.com/tree-sitter-grammars/tree-sitter-luadoc',
  },
  maintainers = { '@amaanq' },
  tier = 2,
}

M.luap = {
  install_info = {
    revision = 'c134aaec6acf4fa95fe4aa0dc9aba3eacdbbe55a',
    url = 'https://github.com/tree-sitter-grammars/tree-sitter-luap',
  },
  maintainers = { '@amaanq' },
  readme_note = 'Lua patterns',
  tier = 2,
}

M.luau = {
  install_info = {
    revision = 'a8914d6c1fc5131f8e1c13f769fa704c9f5eb02f',
    url = 'https://github.com/tree-sitter-grammars/tree-sitter-luau',
  },
  maintainers = { '@amaanq' },
  requires = { 'lua' },
  tier = 2,
}

M.vim = {
  install_info = {
    revision = '3092fcd99eb87bbd0fc434aa03650ba58bd5b43b',
    url = 'https://github.com/tree-sitter-grammars/tree-sitter-vim',
  },
  maintainers = { '@clason' },
  tier = 2,
}

M.vimdoc = {
  install_info = {
    revision = 'f061895a0eff1d5b90e4fb60d21d87be3267031a',
    url = 'https://github.com/neovim/tree-sitter-vimdoc',
  },
  maintainers = { '@clason' },
  tier = 2,
}

M.query = {
  install_info = {
    revision = 'fc5409c6820dd5e02b0b0a309d3da2bfcde2db17',
    url = 'https://github.com/tree-sitter-grammars/tree-sitter-query',
  },
  maintainers = { '@steelsojka' },
  readme_note = 'Tree-sitter query language',
  tier = 2,
}

M.c = {
  install_info = {
    revision = 'ae19b676b13bdcc13b7665397e6d9b14975473dd',
    url = 'https://github.com/tree-sitter/tree-sitter-c',
  },
  maintainers = { '@amaanq' },
  tier = 2,
}

M.cpp = {
  install_info = {
    revision = '8b5b49eb196bec7040441bee33b2c9a4838d6967',
    url = 'https://github.com/tree-sitter/tree-sitter-cpp',
  },
  maintainers = { '@theHamsta' },
  requires = { 'c' },
  tier = 2,
}

M.javascript = {
  install_info = {
    revision = '58404d8cf191d69f2674a8fd507bd5776f46cb11',
    url = 'https://github.com/tree-sitter/tree-sitter-javascript',
  },
  maintainers = { '@steelsojka' },
  requires = { 'ecma', 'jsx' },
  tier = 2,
}

M.typescript = {
  install_info = {
    location = 'typescript',
    revision = '75b3874edb2dc714fb1fd77a32013d0f8699989f',
    url = 'https://github.com/tree-sitter/tree-sitter-typescript',
  },
  maintainers = { '@steelsojka' },
  requires = { 'ecma' },
  tier = 2,
}

M.tsx = {
  install_info = {
    location = 'tsx',
    revision = '75b3874edb2dc714fb1fd77a32013d0f8699989f',
    url = 'https://github.com/tree-sitter/tree-sitter-typescript',
  },
  maintainers = { '@steelsojka' },
  requires = { 'ecma', 'jsx', 'typescript' },
  tier = 2,
}

M.ecma = {
  maintainers = { '@steelsojka' },
  readme_note = 'queries required by javascript, typescript, tsx, qmljs',
  tier = 2,
}

M.jsx = {
  maintainers = { '@steelsojka' },
  readme_note = 'queries required by javascript, tsx',
  tier = 2,
}

M.json = {
  install_info = {
    revision = '001c28d7a29832b06b0e831ec77845553c89b56d',
    url = 'https://github.com/tree-sitter/tree-sitter-json',
  },
  maintainers = { '@steelsojka' },
  tier = 2,
}

M.toml = {
  install_info = {
    revision = '64b56832c2cffe41758f28e05c756a3a98d16f41',
    url = 'https://github.com/tree-sitter-grammars/tree-sitter-toml',
  },
  maintainers = { '@tk-shirasaka' },
  tier = 2,
}

M.yaml = {
  install_info = {
    revision = '4463985dfccc640f3d6991e3396a2047610cf5f8',
    url = 'https://github.com/tree-sitter-grammars/tree-sitter-yaml',
  },
  maintainers = { '@amaanq' },
  tier = 2,
}

M.html = {
  install_info = {
    revision = '73a3947324f6efddf9e17c0ea58d454843590cc0',
    url = 'https://github.com/tree-sitter/tree-sitter-html',
  },
  maintainers = { '@TravonteD' },
  requires = { 'html_tags' },
  tier = 2,
}

M.html_tags = {
  maintainers = { '@TravonteD' },
  readme_note = 'queries required by html, astro, vue, svelte',
  tier = 2,
}

M.css = {
  install_info = {
    revision = 'dda5cfc5722c429eaba1c910ca32c2c0c5bb1a3f',
    url = 'https://github.com/tree-sitter/tree-sitter-css',
  },
  maintainers = { '@TravonteD' },
  tier = 2,
}

M.scss = {
  install_info = {
    revision = 'c478c6868648eff49eb04a4df90d703dc45b312a',
    url = 'https://github.com/serenadeai/tree-sitter-scss',
  },
  maintainers = { '@elianiva' },
  requires = { 'css' },
  tier = 2,
}

M.bash = {
  install_info = {
    revision = 'a06c2e4415e9bc0346c6b86d401879ffb44058f7',
    url = 'https://github.com/tree-sitter/tree-sitter-bash',
  },
  maintainers = { '@TravonteD' },
  tier = 2,
}

M.go = {
  install_info = {
    revision = '2346a3ab1bb3857b48b29d779a1ef9799a248cd7',
    url = 'https://github.com/tree-sitter/tree-sitter-go',
  },
  maintainers = { '@theHamsta', '@WinWisely268' },
  tier = 2,
}

M.gomod = {
  install_info = {
    revision = '2e886870578eeba1927a2dc4bd2e2b3f598c5f9a',
    url = 'https://github.com/camdencheek/tree-sitter-go-mod',
  },
  maintainers = { '@camdencheek' },
  tier = 2,
}

M.rust = {
  install_info = {
    revision = '77a3747266f4d621d0757825e6b11edcbf991ca5',
    url = 'https://github.com/tree-sitter/tree-sitter-rust',
  },
  maintainers = { '@amaanq' },
  tier = 2,
}

M.java = {
  install_info = {
    revision = 'e10607b45ff745f5f876bfa3e94fbcc6b44bdc11',
    url = 'https://github.com/tree-sitter/tree-sitter-java',
  },
  maintainers = { '@p00f' },
  tier = 2,
}

M.kotlin = {
  install_info = {
    revision = '93bfeee1555d2b1442d68c44b0afde2a3b069e46',
    url = 'https://github.com/fwcd/tree-sitter-kotlin',
  },
  tier = 2,
}

M.ruby = {
  install_info = {
    revision = 'ad907a69da0c8a4f7a943a7fe012712208da6dee',
    url = 'https://github.com/tree-sitter/tree-sitter-ruby',
  },
  maintainers = { '@TravonteD' },
  tier = 2,
}

M.php = {
  install_info = {
    location = 'php',
    revision = '3f2465c217d0a966d41e584b42d75522f2a3149e',
    url = 'https://github.com/tree-sitter/tree-sitter-php',
  },
  maintainers = { '@tk-shirasaka', '@calebdw' },
  readme_note = 'PHP with embedded HTML',
  requires = { 'php_only' },
  tier = 2,
}

M.php_only = {
  install_info = {
    location = 'php_only',
    revision = '3f2465c217d0a966d41e584b42d75522f2a3149e',
    url = 'https://github.com/tree-sitter/tree-sitter-php',
  },
  maintainers = { '@tk-shirasaka', '@calebdw' },
  readme_note = 'PHP without embedded HTML',
  tier = 2,
}

M.markdown = {
  install_info = {
    location = 'tree-sitter-markdown',
    revision = 'f969cd3ae3f9fbd4e43205431d0ae286014c05b5',
    url = 'https://github.com/tree-sitter-grammars/tree-sitter-markdown',
  },
  maintainers = { '@MDeiml' },
  readme_note = 'basic highlighting',
  requires = { 'markdown_inline' },
  tier = 2,
}

M.markdown_inline = {
  install_info = {
    location = 'tree-sitter-markdown-inline',
    revision = 'f969cd3ae3f9fbd4e43205431d0ae286014c05b5',
    url = 'https://github.com/tree-sitter-grammars/tree-sitter-markdown',
  },
  maintainers = { '@MDeiml' },
  readme_note = 'needed for full highlighting',
  tier = 2,
}

M.regex = {
  install_info = {
    revision = 'b2ac15e27fce703d2f37a79ccd94a5c0cbe9720b',
    url = 'https://github.com/tree-sitter/tree-sitter-regex',
  },
  maintainers = { '@theHamsta' },
  tier = 2,
}

M.comment = {
  install_info = {
    revision = '66272d2b6c73fb61157541b69dd0a7ce7b42a5ad',
    url = 'https://github.com/stsewd/tree-sitter-comment',
  },
  maintainers = { '@stsewd' },
  tier = 2,
}

M.dockerfile = {
  install_info = {
    revision = '971acdd908568b4531b0ba28a445bf0bb720aba5',
    url = 'https://github.com/camdencheek/tree-sitter-dockerfile',
  },
  maintainers = { '@camdencheek' },
  tier = 2,
}

M.diff = {
  install_info = {
    revision = '2520c3f934b3179bb540d23e0ef45f75304b5fed',
    url = 'https://github.com/tree-sitter-grammars/tree-sitter-diff',
  },
  maintainers = { '@gbprod' },
  tier = 2,
}

M.git_config = {
  install_info = {
    revision = '0fbc9f99d5a28865f9de8427fb0672d66f9d83a5',
    url = 'https://github.com/the-mikedavis/tree-sitter-git-config',
  },
  maintainers = { '@amaanq' },
  tier = 2,
}

M.gitcommit = {
  install_info = {
    revision = '33fe8548abcc6e374feaac5724b5a2364bf23090',
    url = 'https://github.com/gbprod/tree-sitter-gitcommit',
  },
  maintainers = { '@gbprod' },
  tier = 2,
}

M.gitignore = {
  install_info = {
    revision = 'f4685bf11ac466dd278449bcfe5fd014e94aa504',
    url = 'https://github.com/shunsambongi/tree-sitter-gitignore',
  },
  maintainers = { '@theHamsta' },
  tier = 2,
}

M.git_rebase = {
  install_info = {
    revision = '760ba8e34e7a68294ffb9c495e1388e030366188',
    url = 'https://github.com/the-mikedavis/tree-sitter-git-rebase',
  },
  maintainers = { '@gbprod' },
  tier = 2,
}

M.gitattributes = {
  install_info = {
    revision = '1b7af09d45b579f9f288453b95ad555f1f431645',
    url = 'https://github.com/tree-sitter-grammars/tree-sitter-gitattributes',
  },
  maintainers = { '@ObserverOfTime' },
  tier = 2,
}

M.sql = {
  install_info = {
    branch = 'gh-pages',
    revision = '851e9cb257ba7c66cc8c14214a31c44d2f1e954e',
    url = 'https://github.com/derekstride/tree-sitter-sql',
  },
  maintainers = { '@derekstride' },
  tier = 2,
}

M.zig = {
  install_info = {
    revision = '6479aa13f32f701c383083d8b28360ebd682fb7d',
    url = 'https://github.com/tree-sitter-grammars/tree-sitter-zig',
  },
  maintainers = { '@amaanq' },
  tier = 2,
}

M.nix = {
  install_info = {
    revision = 'eabf96807ea4ab6d6c7f09b671a88cd483542840',
    url = 'https://github.com/nix-community/tree-sitter-nix',
  },
  maintainers = { '@leo60228', '@mrcjkb', '@zimbatm' },
  tier = 2,
}

M.make = {
  install_info = {
    revision = '70613f3d812cbabbd7f38d104d60a409c4008b43',
    url = 'https://github.com/tree-sitter-grammars/tree-sitter-make',
  },
  maintainers = { '@lewis6991' },
  tier = 2,
}

M.cmake = {
  install_info = {
    revision = 'c7b2a71e7f8ecb167fad4c97227c838439280175',
    url = 'https://github.com/uyha/tree-sitter-cmake',
  },
  maintainers = { '@uyha' },
  tier = 2,
}

M.meson = {
  install_info = {
    revision = 'c84f3540624b81fc44067030afce2ff78d6ede05',
    url = 'https://github.com/tree-sitter-grammars/tree-sitter-meson',
  },
  maintainers = { '@Decodetalkers' },
  tier = 2,
}

M.ninja = {
  install_info = {
    revision = '0a95cfdc0745b6ae82f60d3a339b37f19b7b9267',
    url = 'https://github.com/alemuller/tree-sitter-ninja',
  },
  maintainers = { '@alemuller' },
  tier = 2,
}

M.latex = {
  install_info = {
    generate = true,
    revision = '7e0ecdc02926c7b9b2e0c76003d4fe7b0944f957',
    url = 'https://github.com/latex-lsp/tree-sitter-latex',
  },
  maintainers = { '@theHamsta', '@clason' },
  tier = 2,
}

M.bibtex = {
  install_info = {
    revision = '8d04ed27b3bc7929f14b7df9236797dab9f3fa66',
    url = 'https://github.com/latex-lsp/tree-sitter-bibtex',
  },
  maintainers = { '@theHamsta', '@clason' },
  tier = 2,
}

M.rst = {
  install_info = {
    revision = '4e562e1598b95b93db4f3f64fe40ddefbc677a15',
    url = 'https://github.com/stsewd/tree-sitter-rst',
  },
  maintainers = { '@stsewd' },
  tier = 2,
}

-- Tier 3: Unmaintained parsers
M.gdscript = {
  install_info = {
    revision = '9686853b696db07118ad110e440d6de0ca6498b4',
    url = 'https://github.com/PrestonKnopp/tree-sitter-gdscript',
  },
  readme_note = 'Godot',
  tier = 3,
}

M.robot = {
  install_info = {
    revision = 'v1.3.0',
    url = 'https://github.com/Hubro/tree-sitter-robot',
  },
  tier = 3,
}

M.roc = {
  install_info = {
    revision = '40e52f343f1b1f270d6ecb2ca898ca9b8cba6936',
    url = 'https://github.com/faldor20/tree-sitter-roc',
  },
  tier = 3,
}

M.vento = {
  install_info = {
    revision = 'edd6596d4b0f392b87fc345dc26d84a6c32f7059',
    url = 'https://github.com/ventojs/tree-sitter-vento',
  },
  tier = 3,
}

M.ziggy = {
  install_info = {
    location = 'tree-sitter-ziggy',
    revision = '4353b20ef2ac750e35c6d68e4eb2a07c2d7cf901',
    url = 'https://github.com/kristoff-it/ziggy',
  },
  tier = 3,
}

M.ziggy_schema = {
  install_info = {
    location = 'tree-sitter-ziggy-schema',
    revision = '4353b20ef2ac750e35c6d68e4eb2a07c2d7cf901',
    url = 'https://github.com/kristoff-it/ziggy',
  },
  tier = 3,
}

return M
