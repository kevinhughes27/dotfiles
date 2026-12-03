local fzf = require('fzf-lua')
local actions = require('fzf-lua.actions')

-- fzf runs in a popup over the whole multiplexer window
local popup = { width = '90%', height = '92%' }

fzf.setup({
  'border-fused',
  fzf_opts = {
    ['--tmux'] = 'center,' .. popup.width .. ',' .. popup.height,
    ['--border'] = 'rounded'
  },
  winopts = {
    preview = {
      default = 'bat',
      layout = 'horizontal'
    }
  },
  oldfiles = {
    cwd_only = true,
    stat_file = true, -- verify files exist on disk
    include_current_session = true, -- include bufs from current session
  },
  grep = {
    rg_opts = "--column --line-number --no-heading --hidden --color=always --smart-case --max-columns=4096 -e", -- defaults + hidden
  },
  actions = {
    files = {
      ['default'] = actions.file_edit_or_qf,
      ['ctrl-s']  = actions.file_split,
      ['ctrl-h']  = actions.file_vsplit,
      ['ctrl-t']  = actions.file_tabedit,
    },
  },
})

-- fzf-lua only knows tmux popups. In a Rex terminal, bin/rex-fzf opens fzf in
-- a Rex floating layer instead, and works as a stand-in for `fzf --tmux`:
-- fzf-lua is told it is in tmux mode, so it runs rex-fzf as a background job
-- rather than in an nvim float. This leans on fzf-lua internals
-- (config.normalize_opts, FzfWin.tmux_columns) and should go once fzf-lua
-- supports Rex itself.
if vim.env.REX_BLOCK and not vim.env.TMUX then
  vim.env.FZF_POPUP_SIZE = popup.width .. ',' .. popup.height
  local rex_fzf = vim.fn.shellescape(vim.fn.stdpath('config') .. '/bin/rex-fzf')

  local config = require('fzf-lua.config')
  local normalize_opts = config.normalize_opts
  config.normalize_opts = function(...)
    local opts = normalize_opts(...)
    if opts then
      opts.fzf_bin = rex_fzf
      opts._is_fzf_tmux = 2
    end
    return opts
  end

  -- tmux mode sizes the preview from the tmux window; use nvim's width as the
  -- nearest stand-in for the Rex window
  require('fzf-lua.win').tmux_columns = function()
    return math.floor(vim.o.columns * tonumber(popup.width:match('%d+')) / 100)
  end
end

vim.keymap.set('n', '<C-p>', ':FzfLua files<CR>', { silent = true })
vim.keymap.set('n', '<C-h>', ':FzfLua oldfiles<CR>', { silent = true })
vim.keymap.set('n', '<C-f>', ':FzfLua grep_cword<CR>', { silent = true })
