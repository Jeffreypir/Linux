--[[
init.lua - Configuração do Neovim

Este arquivo contém as configurações personalizadas para o Neovim, incluindo:
- Configurações gerais do editor
- Mapeamentos de teclas
- Configurações de plugins
- Configurações de LSP (Language Server Protocol)
- Funções personalizadas

Autor: Jefferson 
Data: 2023-10-10

--]]

-- Aliases para comandos comuns
local set = vim.opt -- Configurações do Neovim
local map = vim.api.nvim_set_keymap -- Mapeamento de teclas
local cmd = vim.cmd -- Executar comandos do Vimscript
local g = vim.g -- Variáveis globais do Vim

-- [[
-- Função para mapear teclas de forma simplificada
-- Modo: 'n' (normal), 'i' (inserção), 'v' (visual), 't' (terminal)
-- Tecla: A combinação de teclas a ser mapeada
-- Ação: O comando ou função a ser executada
-- Opções: Tabela de opções (noremap, silent, etc.)
--]]
local function map_keys(mode, keys, action, opts)
    opts = opts or {}
    opts.noremap = opts.noremap == nil and true or opts.noremap -- Ativa noremap por padrão
    opts.silent = opts.silent == nil and true or opts.silent -- Ativa silent por padrão
    map(mode, keys, action, opts)
end

--[[
Configurações Gerais do Neovim
Aqui definimos as opções básicas do editor.
--]]
set.background = 'dark' -- Tema de fundo escuro
set.showcmd = true -- Mostra comandos parciais na linha de status
set.showmatch = true -- Mostra correspondência de parênteses/chaves
set.ignorecase = true -- Ignora maiúsculas/minúsculas nas buscas
set.smartcase = true -- Considera maiúsculas se houver letras maiúsculas na busca
set.incsearch = true -- Busca incremental
set.autowrite = true -- Salva automaticamente antes de comandos como :next e :make
set.title = true -- Mostra o título da janela
set.hls = true -- Destaca resultados da busca
set.number = true -- Mostra números das linhas
set.hid = true -- Esconde buffers em vez de fechá-los
set.ic = true -- Ignora maiúsculas/minúsculas nas buscas
set.showmode = true -- Mostra o modo atual (normal, inserção, etc.)
set.hlsearch = true -- Destaca resultados da busca
set.magic = true -- Habilita padrões de busca "mágicos"
set.breakindent = true -- Mantém a indentação em quebras de linha
set.tabstop = 4 -- Define o tamanho de uma tabulação como 4 espaços
set.shiftwidth = 4 -- Define o tamanho do recuo como 4 espaços
set.expandtab = true -- Converte tabulações em espaços
set.backup = true -- Habilita backup de arquivos
set.splitright = true -- Abre splits à direita
set.splitbelow = true -- Abre splits abaixo
set.wildmenu = true -- Habilita o menu de autocompletar comandos
set.autoread = true -- Recarrega arquivos alterados externamente
set.termguicolors = false -- Desabilita cores verdadeiras no terminal
set.completeopt = "menu,menuone,noselect" -- Opções de autocompletar
set.ttyfast = true -- Habilita renderização mais rápida
set.cursorline = true -- Destaca a linha atual
set.wildmode = "longest,list" -- Modo de autocompletar
set.iskeyword:append { "\\", "~" } -- Adiciona caracteres especiais às palavras-chave

--[[
Mapeamentos de Teclas
Aqui definimos atalhos personalizados para facilitar o uso do editor.
--]]

-- Mapeamentos para o modo de terminal
map_keys('n', 't', '<C-\\><C-N><C-^>') -- Alternar para o terminal
map_keys('t', '<A-h>', '<C-\\><C-N><C-w>h') -- Mover para a janela à esquerda
map_keys('t', '<A-j>', '<C-\\><C-N><C-w>j') -- Mover para a janela abaixo
map_keys('t', '<A-k>', '<C-\\><C-N><C-w>k') -- Mover para a janela acima
map_keys('t', '<A-l>', '<C-\\><C-N><C-w>l') -- Mover para a janela à direita
map_keys('t', 'fdt', '<C-\\><C-N><C-^') -- Sair do terminal

-- Mapeamentos para o modo de inserção
map_keys('i', '<A-h>', '<C-\\><C-N><C-w>h') -- Mover para a janela à esquerda
map_keys('i', '<A-j>', '<C-\\><C-N><C-w>j') -- Mover para a janela abaixo
map_keys('i', '<A-k>', '<C-\\><C-N><C-w>k') -- Mover para a janela acima
map_keys('i', '<A-l>', '<C-\\><C-N><C-w>l') -- Mover para a janela à direita
map_keys('i', 'fdt', '<C-\\><C-N><C-^') -- Sair do terminal
map_keys('i', 'fd', '<ESC>') -- Sair do modo de inserção
map_keys('i', '<leader>z', '<ESC>/<+.*+><CR>vf>xi') -- Preencher placeholders
map_keys('i', '<A-z>','<Esc>:w<CR>a') -- Abrir o explorador de arquivos


-- Mapeamentos para o modo normal
map_keys('n', '<A-h>', '<C-w>h') -- Mover para a janela à esquerda
map_keys('n', '<A-j>', '<C-w>j') -- Mover para a janela abaixo
map_keys('n', '<A-k>', '<C-w>k') -- Mover para a janela acima
map_keys('n', '<A-l>', '<C-w>l') -- Mover para a janela à direita
map_keys('n', 'T', ':terminal<CR>') -- Abrir um terminal
map_keys('n', 'ct', ':split | resize 15 | terminal <CR>') -- Abrir um terminal dividido
map_keys('n', '<C-c>', '<ESC>:let@/=""<CR>') -- Limpar a busca
map_keys('n', '<C-a>', '<cmd>lua vim.lsp.buf.code_action()<CR>') -- Ações de código do LSP
map_keys('n', '<A-t>', ':15split term://bash <CR>') -- Abrir um terminal dividido com bash
map_keys('n', '<A-z>',':w <CR> ') -- Salvar arquivo
vim.api.nvim_set_keymap('n', '<leader>e', ':vsp | vertical resize 130 | terminal ranger<CR>', { noremap = true, silent = true })




--[[
Configurações do Netrw (Explorador de Arquivos)
Aqui definimos como o explorador de arquivos deve se comportar.
--]]
g.netrw_bufsettings = 'noma nomod nu nowrap ro nobl' -- Configurações de buffer
g.netrw_keepdir = 0 -- Mantém o diretório atual ao navegar
g.netrw_banner = 0 -- Oculta o banner
g.netrw_liststyle = 3 -- Exibe arquivos em formato de árvore
g.netrw_browse_split = 4 -- Abre arquivos em uma nova janela
g.netrw_winsize = 80 -- Tamanho da janela
g.netrw_altv = 1 -- Abre splits verticalmente
g.netrw_alto = 0 -- Abre splits horizontalmente
g.netrw_preview = 1 -- Habilita pré-visualização
g.netrw_special_syntax = 1 -- Habilita syntax highlighting
g.netrw_localcopydircmd = 'cp -r' -- Comando para copiar diretórios

--[[
Carregar Configurações e Plugins
Aqui carregamos arquivos externos para configurações e plugins.
--]]
require('settings') -- Configurações personalizadas
require('plugins') -- Gerenciamento de plugins

--[[
Configuração dos Servidores LSP (Language Server Protocol)
Aqui configuramos os servidores de linguagem para autocompletar, linting, etc.
--]]
local lspconfig = require('lspconfig')
local lsp_setup = {
    marksman = {}, -- Markdown
    texlab = {
        settings = {
            texlab = {
                build = {
                    executable = "latexmk",
                    args = { "-pdf", "-interaction=nonstopmode", "-synctex=1", "%f" },
                    onSave = true, -- Compila automaticamente ao salvar
                },
                forwardSearch = {
                    executable = "zathura", -- Ou seu visualizador de PDF preferido
                    args = { "--synctex-forward", "%l:1:%f", "%p" },
                },
                chktex = {
                    onOpenAndSave = true, -- Verifica erros ao abrir e salvar
                },
                formatting = {
                    command = "latexindent", -- Formatação automática
                    args = { "-" },
                },
            },
        },

    }, -- LaTeX
    clangd = { -- C/C++
        cmd = { "clangd", "--background-index" },
        filetypes = { "c", "cpp", "arduino" },
        root_dir = lspconfig.util.root_pattern("compile_commands.json", ".git"),
        settings = {
            clangd = {
                fallbackFlags = { "-std=c++11" }, -- Padrão C++11
            },
        },
    },
    --pyright = {}, -- Python
    jedi_language_server = { -- Python (nova configuração)
        cmd = { "jedi-language-server" },
        filetypes = { "python" },
        settings = {
            jedi = {
                diagnostics = {
                    enable = true,
                },
                workspace = {
                    -- Configurações do workspace (opcional)
                },
            },
        },
    },
    ts_ls = {}, -- TypeScript
    r_language_server = { -- R
        cmd = { "/usr/bin/R", "--no-echo", "-e", "languageserver::run()" }, -- Comando para iniciar o servidor
        filetypes = { "r", "rmd", "quarto" }, -- Tipos de arquivo suportados
        autostart = true, -- Inicia automaticamente
        settings = {
            r = {
                lsp = {
                    rich_documentation = true, -- Habilita documentação rica
                    diagnostics = true, -- Habilita diagnósticos
                    hover = true, -- Habilita informações ao passar o mouse
                },
            },
        },
        on_attach = function(client, bufnr)
            -- Define a variável de ambiente para o servidor LSP
            vim.fn.setenv("R_LIBS_USER", os.getenv("HOME") .. "/r_libs")
        end,
    },
    jdtls = {}, -- Java
    rust_analyzer = { -- Rust
        settings = {
            ['rust-analyzer'] = {},
        },
    },
    emmet_language_server = { -- Emmet (HTML, CSS, etc.)
        filetypes = { "css", "eruby", "html", "javascript", "javascriptreact", "less", "sass", "scss", "pug", "typescriptreact" },
        init_options = {
            includeLanguages = {},
            excludeLanguages = {},
            extensionsPath = {},
            preferences = {},
            showAbbreviationSuggestions = true,
            showExpandedAbbreviation = "always",
            showSuggestionsAsSnippets = false,
            syntaxProfiles = {},
            variables = {},
        },
    },
}

-- Configurar cada servidor LSP
for server, config in pairs(lsp_setup) do
    lspconfig[server].setup(config)
end

--[[
Funções Personalizadas
Aqui definimos funções úteis para automatizar tarefas.
--]]

-- Função para executar o arquivo atual
function run_file()
    local filetype = vim.bo.filetype
    local filename = vim.fn.expand('%:p')
    local filename_no_ext = vim.fn.expand('%:r')

    local commands = {
        python = 'python3 ' .. filename,
        javascript = 'node ' .. filename,
        lua = 'lua ' .. filename,
        sh = 'bash ' .. filename,
        c = 'gcc ' .. filename .. ' -o ' .. filename_no_ext .. ' && ./' .. filename_no_ext,
        cpp = 'g++ ' .. filename .. ' -o ' .. filename_no_ext .. ' && ./' .. filename_no_ext,
        r = 'Rscript ' .. filename,
        arduino = function()
            local handle = io.popen('arduino-cli board list')
            local result = handle:read('*a')
            handle:close()
            local fqbn = 'arduino:avr:uno'
            if fqbn then
                return 'arduino-cli compile --fqbn ' .. fqbn .. ' ' .. filename
            else
                print('Nenhuma placa Arduino conectada foi detectada.')
                return nil
            end
        end,
        tex = 'pdflatex ' .. filename,
    }

    local command = commands[filetype]
    if type(command) == 'function' then
        command = command()
    end

    if command then
        vim.cmd('split | resize 15 | terminal ' .. command)
    else
        print('Tipo de arquivo não suportado ou comando inválido: ' .. filetype)
    end
end

-- Mapeia <F2> para executar o arquivo atual
vim.api.nvim_set_keymap('n', '<F2>', ':lua run_file()<CR>', { noremap = true, silent = true })

-- Função para preencher placeholders no cabeçalho
local function fill_placeholders()
    local filename = vim.fn.expand('%:t:r')
    local lines = vim.api.nvim_buf_get_lines(0, 0, -1, false)
    local datetime = os.date('%Y-%m-%d %H:%M:%S')

    local has_placeholders = false
    for _, line in ipairs(lines) do
        if line:match('<%+name%+>') or line:match('<%+description%+>') then
            has_placeholders = true
            break
        end
    end

    if has_placeholders then
        local name = vim.fn.input('Nome do programa: ', filename)
        local description = vim.fn.input('Descrição: ')

        for i, line in ipairs(lines) do
            lines[i] = line:gsub('<%+name%+>', name)
            :gsub('<%+date%+>', datetime)
            :gsub('<%+update%+>', datetime)
            :gsub('<%+description%+>', description)
        end
    else
        for i, line in ipairs(lines) do
            if line:match('Update in:') then
                lines[i] = line:gsub('Update in: .+', 'Update in: ' .. datetime)
                break
            end
        end
    end

    vim.api.nvim_buf_set_lines(0, 0, -1, false, lines)
end

-- Mapeia um comando para preencher os placeholders
vim.api.nvim_create_user_command('FillHeader', fill_placeholders, {})
vim.api.nvim_set_keymap('n', '<F8>', ':FillHeader <CR>', { noremap = true, silent = true })


-- Mapeamentos personalizados para o Neovim (focado no braço esquerdo)

-- Salvar o arquivo atual
vim.api.nvim_set_keymap('n', '<Leader>s', ':w<CR>', { noremap = true, silent = true })

-- Fechar o buffer atual
vim.api.nvim_set_keymap('n', '<Leader>q', ':bd<CR>', { noremap = true, silent = true })

-- Fechar o Neovim
vim.api.nvim_set_keymap('n', '<Leader>x', ':qa<CR>', { noremap = true, silent = true })

-- Alternar entre buffers
vim.api.nvim_set_keymap('n', '<Leader>n', ':bnext<CR>', { noremap = true, silent = true }) -- Próximo buffer
vim.api.nvim_set_keymap('n', '<Leader>p', ':bprevious<CR>', { noremap = true, silent = true }) -- Buffer anterior

-- Abrir um novo arquivo
vim.api.nvim_set_keymap('n', '<Leader>o', ':e ', { noremap = true, silent = false }) -- Abre o prompt para digitar o nome do arquivo

-- Recarregar o arquivo atual
vim.api.nvim_set_keymap('n', '<Leader>r', ':e!<CR>', { noremap = true, silent = true })

-- Alternar entre splits (janelas divididas)
vim.api.nvim_set_keymap('n', '<Leader>h', '<C-w>h', { noremap = true, silent = true }) -- Move para o split à esquerda
vim.api.nvim_set_keymap('n', '<Leader>j', '<C-w>j', { noremap = true, silent = true }) -- Move para o split abaixo
vim.api.nvim_set_keymap('n', '<Leader>k', '<C-w>k', { noremap = true, silent = true }) -- Move para o split acima
vim.api.nvim_set_keymap('n', '<Leader>l', '<C-w>l', { noremap = true, silent = true }) -- Move para o split à direita

-- Fechar o split atual
vim.api.nvim_set_keymap('n', '<Leader>c', ':close<CR>', { noremap = true, silent = true })

-- Alternar entre tabs
vim.api.nvim_set_keymap('n', '<Leader>t', ':tabnext<CR>', { noremap = true, silent = true }) -- Próxima tab
vim.api.nvim_set_keymap('n', '<Leader>T', ':tabprevious<CR>', { noremap = true, silent = true }) -- Tab anterior

-- Abrir um terminal embutido
vim.api.nvim_set_keymap('n', '<Leader>tt', ':split | terminal<CR>', { noremap = true, silent = true })

-- Pesquisar no arquivo atual
vim.api.nvim_set_keymap('n', '<Leader>f', '/', { noremap = true, silent = false }) -- Abre o modo de pesquisa

-- Função para carregar um template
function carregar_template(template_path)
    if vim.fn.filereadable(template_path) == 1 then
        -- Insere o conteúdo do template no buffer atual
        vim.cmd("0r " .. template_path)
    else
        print("Template não encontrado: " .. template_path)
    end
end

