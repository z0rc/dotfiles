require('mini.statusline').setup({
  content = {
    active = function()
      local mode, mode_hl = MiniStatusline.section_mode({ trunc_width = 120 })
      local search = MiniStatusline.section_searchcount({ trunc_width = 75 })

      if vim.bo.filetype == 'NvimTree' then
        local node = require('nvim-tree.api').tree.get_node_under_cursor()
        local path = node and node.absolute_path and vim.fn.fnamemodify(node.absolute_path, ':~') or ''
        return MiniStatusline.combine_groups({
          { hl = mode_hl, strings = { mode } },
          '%<',
          { hl = 'MiniStatuslineFilename', strings = { path } },
          '%=',
          { hl = mode_hl, strings = { search } },
        })
      end

      local git = MiniStatusline.section_git({ trunc_width = 40 })
      local diff = MiniStatusline.section_diff({ trunc_width = 75 })
      local diagnostics = MiniStatusline.section_diagnostics({ trunc_width = 75 })
      local lsp = MiniStatusline.section_lsp({ trunc_width = 75 })
      local filename = MiniStatusline.section_filename({ trunc_width = 140 })
      local fileinfo = MiniStatusline.section_fileinfo({ trunc_width = 120 })
      local location = MiniStatusline.section_location({ trunc_width = 75 })

      local schema
      if vim.bo.filetype == 'yaml' or vim.bo.filetype == 'json' then
        schema = require('schema-companion').get_current_schemas()
      else
        schema = ''
      end

      return MiniStatusline.combine_groups({
        { hl = mode_hl, strings = { mode } },
        { hl = 'MiniStatuslineDevinfo', strings = { git, diff, diagnostics, lsp } },
        '%<', -- Mark general truncate point
        { hl = 'MiniStatuslineFilename', strings = { filename } },
        '%=', -- End left alignment
        { hl = 'MiniStatuslineFileinfo', strings = { schema, fileinfo } },
        { hl = mode_hl, strings = { search, location } },
      })
    end,
  },
})
