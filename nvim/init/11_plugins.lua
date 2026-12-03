require('mini.basics').setup({
  options = {
    extra_ui = true,
  },
  autocommands = {
    relnum_in_visual_mode = true,
  },
})
require('mini.extra').setup()
require('mini.ai').setup({
  search_method = 'cover_or_nearest',
  custom_textobjects = {
    B = MiniExtra.gen_ai_spec.buffer(),
    F = require('mini.ai').gen_spec.treesitter({ a = '@function.outer', i = '@function.inner' }),
  },
})
require('mini.bracketed').setup()
require('mini.bufremove').setup()
require('mini.git').setup()
require('mini.diff').setup()
require('mini.pairs').setup({
  modes = { command = true },
  -- https://github.com/nvim-mini/mini.nvim/issues/835
  mappings = {
    -- prevents the action if the cursor is just before any character or next to a "\"
    ['('] = { action = 'open', pair = '()', neigh_pattern = '[^\\][%s%)%]%}]' },
    ['['] = { action = 'open', pair = '[]', neigh_pattern = '[^\\][%s%)%]%}]' },
    ['{'] = { action = 'open', pair = '{}', neigh_pattern = '[^\\][%s%)%]%}]' },
    -- this is default (prevents the action if the cursor is just next to a "\")
    [')'] = { action = 'close', pair = '()', neigh_pattern = '[^\\].' },
    [']'] = { action = 'close', pair = '[]', neigh_pattern = '[^\\].' },
    ['}'] = { action = 'close', pair = '{}', neigh_pattern = '[^\\].' },
    -- prevents the action if the cursor is just before or next to any character
    ['"'] = { action = 'closeopen', pair = '""', neigh_pattern = '[^%w][^%w]', register = { cr = false } },
    ["'"] = { action = 'closeopen', pair = "''", neigh_pattern = '[^%w][^%w]', register = { cr = false } },
    ['`'] = { action = 'closeopen', pair = '``', neigh_pattern = '[^%w][^%w]', register = { cr = false } },
  },
})
require('mini.surround').setup({
  search_method = 'cover_or_nearest',
})
require('mini.notify').setup()
require('mini.pick').setup()
require('mini.cmdline').setup()
require('mini.indentscope').setup({
  draw = {
    delay = 0,
    animation = require('mini.indentscope').gen_animation.none(),
  },
})
require('mini.misc').setup()
MiniMisc.setup_auto_root()
MiniMisc.setup_restore_cursor()
require('mini.icons').setup()
MiniIcons.mock_nvim_web_devicons()
require('mini.statuscolumn').setup()
require('mini.map').setup({
  integrations = {
    require('mini.map').gen_integration.builtin_search(),
    require('mini.map').gen_integration.diff(),
    require('mini.map').gen_integration.diagnostic(),
  },
})
-- open() honors b:minimap_disable, which ftplugins set only after init
vim.api.nvim_create_autocmd('VimEnter', { callback = function() MiniMap.open() end })

require('treesitter-modules').setup({
  auto_install = true,
  highlight = { enable = true, disable = { 'zsh' } },
  fold = { enable = true },
  -- treesitter indentation is worse than built-in for these
  indent = { enable = true, disable = { 'bash', 'yaml' } },
})
-- below mini.map's window (zindex 10)
require('treesitter-context').setup({ zindex = 5 })

require('reticle').setup()
require('git-rebase-auto-diff').setup()
require('tmux').setup({
  navigation = { enable_default_keybindings = false },
  resize = { enable_default_keybindings = false },
  copy_sync = { enable = false },
})
require('schema-companion').setup({})
require('helm-ls').setup()
require('markview').setup({
  preview = {
    filetypes = { 'markdown', 'codecompanion' },
    ignore_buftypes = {},
  },
})
require('precognition').setup({
  startVisible = false,
  showBlankVirtLine = false,
})

vim.cmd.packadd('nohlsearch')
vim.cmd.packadd('nvim.undotree')
