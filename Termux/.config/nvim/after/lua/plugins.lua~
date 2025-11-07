-- Configuração do Packer
local use = require('packer').use
require('packer').startup(function()
    -- Gerenciador de pacotes
    use 'wbthomason/packer.nvim'

    -- LSP
    use 'neovim/nvim-lspconfig'
    use 'williamboman/mason.nvim'  -- Gerenciador de LSPs, linters, etc.
    use 'mfussenegger/nvim-jdtls'  -- Suporte a Java
    use 'mfussenegger/nvim-dap'    -- Debug Adapter Protocol

    -- Autocompletar
    use {
        "hrsh7th/nvim-cmp",         -- Autocompletar principal
        requires = {
            "hrsh7th/cmp-buffer",   -- Completar com base no buffer
            "hrsh7th/cmp-path",     -- Completar caminhos de arquivos
            "hrsh7th/cmp-cmdline",  -- Completar na linha de comando
            "hrsh7th/cmp-nvim-lsp", -- Completar com base no LSP
            "hrsh7th/cmp-omni",     -- Completar com base em omni-func
        },
    }
    use 'saadparwaiz1/cmp_luasnip'  -- Integração com snippets

    -- Snippets
    use {
        "L3MON4D3/LuaSnip",         -- Snippets
        config = function()
            require("luasnip").setup()
        end,
    }

    -- Interface
    use {
        'nvim-lualine/lualine.nvim', -- Barra de status
        requires = { 'nvim-tree/nvim-web-devicons', opt = true }
    }
    use "yorik1984/lualine-theme.nvim" -- Tema para lualine
    use "lukas-reineke/indent-blankline.nvim" -- Destaque de indentação

    -- Syntax highlighting e Treesitter
    use {
        'nvim-treesitter/nvim-treesitter', -- Syntax highlighting
        run = ':TSUpdate'
    }
    use 'sudar/vim-arduino-syntax'  -- Syntax highlighting para Arduino

    -- Temas
    use 'elvessousa/sobrio'         -- Tema de cores

    -- Outros
    use 'artempyanykh/marksman'     -- Suporte a Markdown
end)

-- Configuração do LSP
local capabilities = require('cmp_nvim_lsp').default_capabilities()
local lspconfig = require('lspconfig')

-- Habilitar servidores LSP com capacidades adicionais do nvim-cmp
--local servers = { 'clangd', 'rust_analyzer', 'pyright', 'ts_ls' }
local servers = { 'clangd', 'rust_analyzer', 'ts_ls' }
for _, lsp in ipairs(servers) do
    lspconfig[lsp].setup {
        capabilities = capabilities,
    }
end

-- Configuração do nvim-cmp
local cmp = require 'cmp'
local luasnip = require 'luasnip'

cmp.setup {
    snippet = {
        expand = function(args)
            luasnip.lsp_expand(args.body)
        end,
    },
    mapping = cmp.mapping.preset.insert({
        ['<C-d>'] = cmp.mapping.scroll_docs(-4),  -- Rolar para trás na documentação
        ['<C-f>'] = cmp.mapping.scroll_docs(4),   -- Rolar para frente na documentação
        ['<C-Space>'] = cmp.mapping.complete(),   -- Abrir completar
        ['<CR>'] = cmp.mapping.confirm {          -- Confirmar seleção
            behavior = cmp.ConfirmBehavior.Replace,
            select = true,
        },
        ['<Tab>'] = cmp.mapping(function(fallback)
            if cmp.visible() then
                cmp.select_next_item()            -- Selecionar próximo item no completar
            elseif luasnip.expand_or_jumpable() then
                luasnip.expand_or_jump()          -- Expandir snippet ou pular para o próximo placeholder
            else
                fallback()                        -- Comportamento padrão do Tab
            end
        end, { 'i', 's' }),
        ['<S-Tab>'] = cmp.mapping(function(fallback)
            if cmp.visible() then
                cmp.select_prev_item()            -- Selecionar item anterior no completar
            elseif luasnip.jumpable(-1) then
                luasnip.jump(-1)                  -- Pular para o placeholder anterior
            else
                fallback()                        -- Comportamento padrão do Shift+Tab
            end
        end, { 'i', 's' }),
    }),
    sources = {
        { name = 'nvim_lsp' },  -- Completar com base no LSP
        { name = 'luasnip' },   -- Completar com base em snippets
    },
}
