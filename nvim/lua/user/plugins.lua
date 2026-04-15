--1. To auto install the manager with bootstrap

local path_package = vim.fn.stdpath('data') .. '/site'
local mini_path = path_package .. '/pack/deps/start/mini.nvim'
if not vim.loop.fs_stat(mini_path) then
  vim.fn.system({ 'git', 'clone', '--filter=blob:none', 'https://github.com/echasnovski/mini.nvim', mini_path })
  vim.cmd('packadd mini.nvim | helptags ALL')
end

-- 2. Setup the manager
local MiniDeps = require('mini.deps')
MiniDeps.setup({ path = { package = path_package } })

-- 3. Add your first plugins
local add = MiniDeps.add


-- nvim tree
add('nvim-tree/nvim-web-devicons')
add('nvim-tree/nvim-tree.lua')
require('nvim-tree').setup({})

-- pairing
add('echasnovski/mini.pairs')
add('echasnovski/mini.surround')
require('mini.pairs').setup({})
require('mini.surround').setup({})

--LSP Support
add('neovim/nvim-lspconfig')
add('williamboman/mason.nvim')
add ('williamboman/mason-lspconfig.nvim')

--Autocompletion engine
add('hrsh7th/nvim-cmp')
add('hrsh7th/cmp-nvim-lsp')
add('L3MON4D3/LuaSnip')

-- Colorscheme
add('folke/tokyonight.nvim')

-- Keybind helper (Which-key)
add('folke/which-key.nvim')

-- Apply the colorscheme
vim.o.termguicolors = true
vim.cmd.colorscheme('tokyonight')
