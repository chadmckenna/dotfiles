local gitsigns = require('gitsigns')

gitsigns.setup()

-- Jump between hunks; falls back to vim's diff motions inside diff views
vim.keymap.set('n', ']c', function()
  if vim.wo.diff then
    vim.cmd.normal({ ']c', bang = true })
  else
    gitsigns.nav_hunk('next')
  end
end, { desc = "Next git hunk" })

vim.keymap.set('n', '[c', function()
  if vim.wo.diff then
    vim.cmd.normal({ '[c', bang = true })
  else
    gitsigns.nav_hunk('prev')
  end
end, { desc = "Previous git hunk" })

vim.keymap.set('n', '<leader>hp', gitsigns.preview_hunk_inline, { desc = "Preview hunk inline" })
vim.keymap.set('n', '<leader>hs', gitsigns.stage_hunk, { desc = "Stage hunk" })
vim.keymap.set('n', '<leader>hr', gitsigns.reset_hunk, { desc = "Reset hunk" })
vim.keymap.set('n', '<leader>hb', function() gitsigns.blame_line({ full = true }) end, { desc = "Blame line" })
