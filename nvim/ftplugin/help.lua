vim.wo.statuscolumn = ''
vim.bo.bufhidden = 'unload'
vim.wo.sidescrolloff = 0

vim.b.minimap_disable = true
vim.b.miniindentscope_disable = true

vim.cmd.wincmd('L')
vim.cmd('vertical resize 79')

-- hide minimap on opening help and reopen it again on closing
local map_win = MiniMap.current.win_data[vim.api.nvim_get_current_tabpage()]
if map_win and vim.api.nvim_win_is_valid(map_win) then
  MiniMap.close()
  vim.api.nvim_create_autocmd('WinClosed', {
    pattern = tostring(vim.api.nvim_get_current_win()),
    once = true,
    callback = vim.schedule_wrap(function() MiniMap.open() end),
  })
end
