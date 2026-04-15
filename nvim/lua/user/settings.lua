-- user settings are here, I still need to pimp it :)

vim.g.mapleader = ' '

vim.o.number = true
vim.o.ignorecase = true
vim.o.smartcase = true
vim.o.hlsearch = true
vim.o.wrap = true
vim.o.breakindent = true
vim.o.tabstop = 3
vim.o.shiftwidth = 3


--SAVE
vim.keymap.set('n', '<space>w', '<cmd>write<cr>', {desc = 'Save'}) -- space w

--use browser
vim.keymap.set('n', '<leader>e', '<cmd>NvimTreeToggle<cr>', { desc = 'Toggle Explorer' }) -- ,e

-- splitting the code
vim.o.splitright = true
vim.o.splitbelow = true

-- keybinds to move focus between windows 
vim.keymap.set('n', '<C-Left>',  '<C-w>h', { desc = 'Move left' })
vim.keymap.set('n', '<C-Down>',  '<C-w>j', { desc = 'Move down' })
vim.keymap.set('n', '<C-Up>',    '<C-w>k', { desc = 'Move up' })
vim.keymap.set('n', '<C-Right>', '<C-w>l', { desc = 'Move right' })
