-- smart-splits: move/resize seamlessly across nvim splits and multiplexer panes.
-- At an nvim edge the move or resize is handed to the multiplexer backend.
--
-- tmux must also forward the keys to nvim when it is in the foreground, or
-- nvim never sees them: tmux.conf branches on @pane-is-vim, which backend-tmux
-- keeps up to date.
require('smart-splits').setup({
  resize = { amount = 5 },
  mux = {
    backend = { 'smart-splits-backend-tmux' },
    -- nvim often runs outside any multiplexer, which is not worth a warning
    warn_if_unusable = false,
  },
})

local ss = require('smart-splits')
vim.keymap.set('n', '<C-Left>',  ss.move_cursor_left)
vim.keymap.set('n', '<C-Down>',  ss.move_cursor_down)
vim.keymap.set('n', '<C-Up>',    ss.move_cursor_up)
vim.keymap.set('n', '<C-Right>', ss.move_cursor_right)
vim.keymap.set('n', '<A-Left>',  ss.resize_left)
vim.keymap.set('n', '<A-Right>', ss.resize_right)
vim.keymap.set('n', '<A-Up>',    ss.resize_up)
vim.keymap.set('n', '<A-Down>',  ss.resize_down)
