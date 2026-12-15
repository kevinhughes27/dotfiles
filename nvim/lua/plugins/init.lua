-- Plugins
--
-- vim.pack never auto-updates. Manual maintenance:
--   :packupdate ++lockfile   sync to committed lockfile
--   :packupdate              update everything
--   :packupdate name         update a plugin, write file to apply
--   :packdel name            remove a plugin
--

-- order matters: dependencies and shared palettes before consumers.
vim.pack.add({
  -- colorscheme, load early so its palette/highlights exist for everything else
  { src = 'https://github.com/navarasu/onedark.nvim' },

  -- icons (tiny-devicons-auto-colors reads onedark.palette)
  { src = 'https://github.com/nvim-tree/nvim-web-devicons' },
  { src = 'https://github.com/rachartier/tiny-devicons-auto-colors.nvim' },

  -- treesitter
  -- parsers are (re)built via the PackChanged hook in plugins/treesitter.lua
  { src = 'https://github.com/nvim-treesitter/nvim-treesitter', version = 'main' },

  -- completion + snippets
  { src = 'https://github.com/saghen/blink.cmp', version = 'v1.10.2' },
  { src = 'https://github.com/moyiz/blink-emoji.nvim' },
  { src = 'https://github.com/L3MON4D3/LuaSnip' },

  -- fzf
  { src = 'https://github.com/ibhagwan/fzf-lua' },

  -- nvim-tree
  { src = 'https://github.com/nvim-tree/nvim-tree.lua' },

  -- git
  { src = 'https://github.com/lewis6991/gitsigns.nvim' },
  { src = 'https://github.com/linrongbin16/gitlinker.nvim' },

  -- ui
  { src = 'https://github.com/nvim-lualine/lualine.nvim' },
  { src = 'https://github.com/rafcamlet/tabline-framework.nvim' },
  { src = 'https://github.com/luukvbaal/statuscol.nvim' },
  { src = 'https://github.com/MeanderingProgrammer/render-markdown.nvim' },

  -- splits, with a backend for each multiplexer (see plugins/splits.lua)
  { src = 'https://github.com/smart-splits-nvim/smart-splits.nvim' },
  { src = 'https://github.com/smart-splits-nvim/backend-tmux' },
  { src = 'https://github.com/rawnly/smart-splits-backend-rex' },

  -- testing
  { src = 'https://github.com/vim-test/vim-test' },
  { src = 'https://github.com/preservim/vimux' },

  -- editing niceties
  { src = 'https://github.com/itchyny/vim-highlighturl' },
  { src = 'https://github.com/ibhagwan/smartyank.nvim' },
  { src = 'https://github.com/vladdoster/remember.nvim' },
})

-- only plugins that need configuring are listed
for _, m in ipairs({
  'theme',
  'icons',
  'treesitter',
  'cmp',
  'fzf',
  'git',
  'lualine',
  'tabline',
  'statuscol',
  'markdown',
  'nvim-tree',
  'splits',
  'vim-test',
  'smartyank',
  'remember',
}) do
  require('plugins.' .. m)
end
