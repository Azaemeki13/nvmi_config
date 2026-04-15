--- 1. Setup Mason (The "App Store" for your servers)
require('mason').setup()
require('mason-lspconfig').setup({
    ensure_installed = { 'clangd' }
})

-- 2. Define your Handshake (Capabilities)
local capabilities = require('cmp_nvim_lsp').default_capabilities()

-- 3. Modern 0.11+ LSP Logic (No more require('lspconfig'))
-- We use the built-in vim.lsp.config API
vim.lsp.config('clangd', {
    cmd = {
        "clangd",
        "--header-insertion=never",
        "--std=c++98" -- Precision for 42 School
    },
    capabilities = capabilities,
})

-- 4. Automatically start the server
vim.lsp.enable('clangd')

-- 5. LSP Keybinds (Logic: Only activate when the server is connected)
vim.api.nvim_create_autocmd('LspAttach', {
    callback = function(event)
        local opts = {buffer = event.buf}
        vim.keymap.set('n', 'K',  vim.lsp.buf.hover, opts)
        vim.keymap.set('n', 'gd', vim.lsp.buf.definition, opts)
        vim.keymap.set('n', 'gD', vim.lsp.buf.declaration, opts)
        vim.keymap.set('n', '<leader>rn', vim.lsp.buf.rename, opts)
    end,
})

-- 6. Autocompletion UI Logic (Remains the same)
local cmp = require('cmp')
cmp.setup({
    snippet = {
        expand = function(args)
            require('luasnip').lsp_expand(args.body)
        end,
    },
    mapping = cmp.mapping.preset.insert({
        ['<CR>'] = cmp.mapping.confirm({ select = true }),
        ['<Tab>'] = cmp.mapping.select_next_item(),
    }),
    sources = cmp.config.sources({
        { name = 'nvim_lsp' },
    })
})
