require('diffview').setup()

-- Harpoon-style toggle for the git review pane
vim.keymap.set('n', '<leader>gv', function()
  local lib = require('diffview.lib')
  if lib.get_current_view() then
    vim.cmd('DiffviewClose')
  else
    vim.cmd('DiffviewOpen')
  end
end, { desc = "Toggle git diff review" })

vim.keymap.set('n', '<leader>gh', '<cmd>DiffviewFileHistory %<cr>', { desc = "File history (current file)" })
