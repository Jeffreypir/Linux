
--
-- Alias for commands
local set = vim.opt
local map = vim.api.nvim_set_keymap
local cmd = vim.cmd
local  g  = vim.g
-- 
--
-- Commands vimscript
set.background = 'dark'
--
-- Configuration terminal mode
--
--  <mode>  <keys>       <actions>         <options>
map( 'n',  't'    , '<C-\\><C-N><C-^>',  {noremap=true})
map( 't',  '<A-h>', '<C-\\><C-N><C-w>h', {noremap=true})
map( 't',  '<A-j>', '<C-\\><C-N><C-w>j', {noremap=true})
map( 't',  '<A-k>', '<C-\\><C-N><C-w>k', {noremap=true})
map( 't',  '<A-l>', '<C-\\><C-N><C-w>l', {noremap=true})
map( 't',  'fdt'  , '<C-\\><C-N><C-^',   {noremap=true})
--
-- Configuration insertion mode
--
map( 'i',  '<A-h>', '<C-\\><C-N><C-w>h', {noremap=true})
map( 'i',  '<A-j>', '<C-\\><C-N><C-w>j', {noremap=true})
map( 'i',  '<A-k>', '<C-\\><C-N><C-w>k', {noremap=true})
map( 'i',  '<A-l>', '<C-\\><C-N><C-w>l', {noremap=true})
map( 'i',  'fdt'  , '<C-\\><C-N><C-^'  , {noremap=true})
--
-- Configuration normal mode 
--
map( 'n',  '<A-h>', '<C-w>h', {noremap=true})
map( 'n',  '<A-j>', '<C-w>j', {noremap=true})
map( 'n',  '<A-k>', '<C-w>k', {noremap=true})
map( 'n',  '<A-l>', '<C-w>l', {noremap=true})
--
-- Esc shorcut 
--
map( 'i',  'fd'  , '<ESC>',   {noremap=true})
--
--  Explorer
--
map( 'n',  '<F4>', ':Explore<CR>', {noremap=true, silent=true})
--
-- Open terminal
-- 
map( 'n',  'T', ':terminal<CR>', {noremap=true, silent=true})
map( 'n',  'ct', ':split | resize 15 | terminal <CR>', {noremap=true, silent=true})
--
-- Clear source
map( 'n',  '<C-c>', '<ESC>:let@/=""<CR>', {noremap=true, silent=true})
map( 'n',  '<C-a>', '<cmd>lua vim.lsp.buf.code_action()<CR>', {noremap=true, silent=true})
--
-- Jump 
--
map( 'i',  '<leader>z', '<ESC>/<+.*+><CR>vf>xi', {noremap=true, silent=true})
map( 'n',  ':noremap <silent><C-@> <esc>:e # <CR>', '<ESC>:e # <CR>', {noremap=true, silent=true})
map( 'n',  '<A-t>', ':15split term://bash <CR>', {noremap=true, silent=true})
--
-- Set options
--
set.iskeyword:append {"\\","~"}
set.showcmd	     = true	    -- Show (partial) command in status line.
set.showmatch    = true     -- Show matching brackets.
set.ignorecase   = true     -- Do case insensitive matching
set.smartcase	 = true	    -- Do smart case matching
set.incsearch	 = true	    -- Incremental search
set.autowrite	 = true	    -- Automatically save before commands like :next and :make set.hidden		    
set.title        = true
set.hls          = true
set.number       = true
set.hid          = true
set.ic           = true
set.showmode     = true
set.hlsearch     = true
set.magic        = true
set.breakindent  = true
set.tabstop      = 4
set.shiftwidth   = 4
set.expandtab	   = true
set.backup       = true
set.splitright   = true
set.splitbelow   = true
set.wildmenu     = true
set.autoread     = true
set.termguicolors = false
set.completeopt="menu,menuone,noselect"
set.ttyfast = true
set.cursorline = true
set.wildmode = "longest,list"

--
-- Brownser folder
--
g.netrw_bufsettings  = 'noma nomod nu nowrap ro nobl'
g.netrw_keepdir      = 0 
g.netrw_banner       = 0
g.netrw_liststyle    = 3
g.netrw_browse_split = 4
g.netrw_winsize      = 80
g.netrw_altv         = 1
g.netrw_alto         = 0
g.netrw_preview      = 1
g.netrw_special_syntax = 1
g.netrw_localcopydircmd = 'cp -r'


require('settings')
require('plugins')

-- Setup language servers.
local lspconfig = require('lspconfig')

lspconfig.marksman.setup{}
lspconfig.texlab.setup{}
--lspconfig.clangd.setup{}
-- Configuração do clangd
lspconfig.clangd.setup({
    cmd = { "clangd", "--background-index" }, -- Comando para iniciar o clangd
    filetypes = { "c", "cpp", "arduino" },   -- Tipos de arquivo suportados
    root_dir = lspconfig.util.root_pattern("compile_commands.json", ".git"), -- Raiz do projeto
    settings = {
        clangd = {
            -- Configurações específicas do clangd
            fallbackFlags = { "-std=c++11" }, -- Padrão C++11
        },
    },
})

lspconfig.pyright.setup {}
lspconfig.ts_ls.setup {}
lspconfig.r_language_server.setup{}
lspconfig.jdtls.setup{}
lspconfig.rust_analyzer.setup {
    -- Server-specific settings. See `:help lspconfig-setup`
    settings = {
        ['rust-analyzer'] = {},
    },
}


lspconfig.emmet_language_server.setup({
    filetypes = { "css", "eruby", "html", "javascript", "javascriptreact", "less", "sass", "scss", "pug", "typescriptreact" },
    -- Read more about this options in the [vscode docs](https://code.visualstudio.com/docs/editor/emmet#_emmet-configuration).
    -- **Note:** only the options listed in the table are supported.
    init_options = {
        ---@type table<string, string>
        includeLanguages = {},
        --- @type string[]
        excludeLanguages = {},
        --- @type string[]
        extensionsPath = {},
        --- @type table<string, any> [Emmet Docs](https://docs.emmet.io/customization/preferences/)
        preferences = {},
        --- @type boolean Defaults to `true`
        showAbbreviationSuggestions = true,
        --- @type "always" | "never" Defaults to `"always"`
        showExpandedAbbreviation = "always",
        --- @type boolean Defaults to `false`
        showSuggestionsAsSnippets = false,
        --- @type table<string, any> [Emmet Docs](https://docs.emmet.io/customization/syntax-profiles/)
        syntaxProfiles = {},
        --- @type table<string, string> [Emmet Docs](https://docs.emmet.io/customization/snippets/#variables)
        variables = {},
    },
})


-- Global mappings.
-- See `:help vim.diagnostic.*` for documentation on any of the below functions
vim.keymap.set('n', '<space>e', vim.diagnostic.open_float)
vim.keymap.set('n', '[d', vim.diagnostic.goto_prev)
vim.keymap.set('n', ']d', vim.diagnostic.goto_next)
vim.keymap.set('n', '<space>q', vim.diagnostic.setloclist)

-- Use LspAttach autocommand to only map the following keys
-- after the language server attaches to the current buffer
vim.api.nvim_create_autocmd('LspAttach', {
    group = vim.api.nvim_create_augroup('UserLspConfig', {}),
    callback = function(ev)
        -- Enable completion triggered by <c-x><c-o>
        vim.bo[ev.buf].omnifunc = 'v:lua.vim.lsp.omnifunc'

        -- Buffer local mappings.
        -- See `:help vim.lsp.*` for documentation on any of the below functions
        local opts = { buffer = ev.buf }
        vim.keymap.set('n', 'gD', vim.lsp.buf.declaration, opts)
        vim.keymap.set('n', 'gd', vim.lsp.buf.definition, opts)
        vim.keymap.set('n', 'K', vim.lsp.buf.hover, opts)
        vim.keymap.set('n', 'gi', vim.lsp.buf.implementation, opts)
        vim.keymap.set('n', '<C-k>', vim.lsp.buf.signature_help, opts)
        vim.keymap.set('n', '<space>wa', vim.lsp.buf.add_workspace_folder, opts)
        vim.keymap.set('n', '<space>wr', vim.lsp.buf.remove_workspace_folder, opts)
        vim.keymap.set('n', '<space>wl', function()
            print(vim.inspect(vim.lsp.buf.list_workspace_folders()))
        end, opts)
        vim.keymap.set('n', '<space>D', vim.lsp.buf.type_definition, opts)
        vim.keymap.set('n', '<space>rn', vim.lsp.buf.rename, opts)
        vim.keymap.set('n', '<space>ca', vim.lsp.buf.code_action, opts)
        vim.keymap.set('n', 'gr', vim.lsp.buf.references, opts)
        vim.keymap.set('n', '<space>f', function()
            vim.lsp.buf.format { async = true }
        end, opts)
    end,
})

-- Status personalizado Jefferson 

require('lualine').setup {
    options = {
        icons_enabled = true,
        theme = 'auto',
        component_separators = { left = '', right = ''},
        section_separators = { left = '', right = ''},
        disabled_filetypes = {
            statusline = {},
            winbar = {},
        },
        ignore_focus = {},
        always_divide_middle = true,
        globalstatus = false,
        refresh = {
            statusline = 1000,
            tabline = 1000,
            winbar = 1000,
        }
    },
    sections = {
        lualine_a = {'mode'},
        lualine_b = {'branch', 'diff', 'diagnostics'},
        lualine_c = {'filename'},
        lualine_x = {'encoding', 'fileformat', 'filetype'},
        lualine_y = {'progress'},
        lualine_z = {'location'}
    },
    inactive_sections = {
        lualine_a = {},
        lualine_b = {},
        lualine_c = {'filename'},
        lualine_x = {'location'},
        lualine_y = {},
        lualine_z = {}
    },
    tabline = {},
    winbar = {},
    inactive_winbar = {},
    extensions = {}
}

-- dark theme
require("lualine").setup {
    options = {
        theme = "newpaper-dark"
        -- empty with newpaper colorscheme  
    }
}

require("mason").setup()

-- blank line
local highlight = {
    "RainbowRed",
    "RainbowYellow",
    "RainbowBlue",
    "RainbowOrange",
    "RainbowGreen",
    "RainbowViolet",
    "RainbowCyan",
}

-- Configuracoes personalizadas  ------------- 
require("mappings")

-- Carregar configuração do nvim-cmp
require("cmp_config")

-- Carregar configuração do LuaSnip
require("luasnip_config")

-- Fim Configuracoes personalizadas --------

local hooks = require "ibl.hooks"
-- create the highlight groups in the highlight setup hook, so they are reset
-- every time the colorscheme changes
hooks.register(hooks.type.HIGHLIGHT_SETUP, function()
    vim.api.nvim_set_hl(0, "RainbowRed", { fg = "#E06C75" })
    vim.api.nvim_set_hl(0, "RainbowYellow", { fg = "#E5C07B" })
    vim.api.nvim_set_hl(0, "RainbowBlue", { fg = "#61AFEF" })
    vim.api.nvim_set_hl(0, "RainbowOrange", { fg = "#D19A66" })
    vim.api.nvim_set_hl(0, "RainbowGreen", { fg = "#98C379" })
    vim.api.nvim_set_hl(0, "RainbowViolet", { fg = "#C678DD" })
    vim.api.nvim_set_hl(0, "RainbowCyan", { fg = "#56B6C2" })
end)

require("ibl").setup { indent = { highlight = highlight } }

require'nvim-treesitter.configs'.setup {
    -- A list of parser names, or "all" (the five listed parsers should always be installed)
    ensure_installed = { "c", "lua", "vim", "vimdoc", "query", "java", "python", "r", "cpp"},

    -- Install parsers synchronously (only applied to `ensure_installed`)
    --sync_install = false,

    -- Automatically install missing parsers when entering buffer
    -- Recommendation: set to false if you don't have `tree-sitter` CLI installed locally
    auto_install = true,

    -- List of parsers to ignore installing (or "all")
    ignore_install = { "javascript"},

    ---- If you need to change the installation directory of the parsers (see -> Advanced Setup)
    -- parser_install_dir = "/some/path/to/store/parsers", -- Remember to run vim.opt.runtimepath:append("/some/path/to/store/parsers")!

    highlight = {
        enable = true,

        -- NOTE: these are the names of the parsers and not the filetype. (for example if you want to
        -- disable highlighting for the `tex` filetype, you need to include `latex` in this list as this is
        -- the name of the parser)
        -- list of language that will be disabled
        --disable = { "c", "rust" },
        -- Or use a function for more flexibility, e.g. to disable slow treesitter highlight for large files
        disable = function(lang, buf)
            local max_filesize = 100 * 1024 -- 100 KB
            local ok, stats = pcall(vim.loop.fs_stat, vim.api.nvim_buf_get_name(buf))
            if ok and stats and stats.size > max_filesize then
                return true
            end
        end,

        -- Setting this to true will run `:h syntax` and tree-sitter at the same time.
        -- Set this to `true` if you depend on 'syntax' being enabled (like for indentation).
        -- Using this option may slow down your editor, and you may see some duplicate highlights.
        -- Instead of true it can also be a list of languages
        additional_vim_regex_highlighting = false,
    },
}
-- Função para executar o arquivo atual no terminal
function run_file()
    -- Obtém o tipo de arquivo (filetype) e o caminho do arquivo
    local filetype = vim.bo.filetype
    local filename = vim.fn.expand('%:p')  -- Caminho completo do arquivo
    local filename_no_ext = vim.fn.expand('%:r')  -- Nome do arquivo sem extensão

    -- Define os comandos para diferentes tipos de arquivo
    local commands = {
        python = 'python3 ' .. filename,
        javascript = 'node ' .. filename,
        lua = 'lua ' .. filename,
        sh = 'bash ' .. filename,
        c = 'gcc ' .. filename .. ' -o ' .. filename_no_ext .. ' && ./' .. filename_no_ext,
        cpp = 'g++ ' .. filename .. ' -o ' .. filename_no_ext .. ' && ./' .. filename_no_ext,
        r = 'Rscript ' .. filename,
        arduino = function()
            -- Executa o comando para listar as placas conectadas
            local handle = io.popen('arduino-cli board list')
            local result = handle:read('*a')
            handle:close()

            -- Procura pelo FQBN na saída do comando
            --local fqbn = result:match('(%S+)%s+serial%s+%S+%s+(%S+)')
            local fqbn = 'arduino:avr:uno'
            if fqbn then 
                return 'arduino-cli compile --fqbn ' .. fqbn .. ' ' .. filename
            else
                print('Nenhuma placa Arduino conectada foi detectada.')
                return nil
            end
        end,
        tex = 'pdflatex ' .. filename,  -- Comando para compilar arquivos LaTeX
        -- Adicione mais tipos de arquivo conforme necessário
    }

    -- Verifica se o tipo de arquivo tem um comando correspondente
    local command = commands[filetype]
    if type(command) == 'function' then
        command = command()  -- Chama a função para obter o comando dinâmico
    end

    if command then
        -- Abre um terminal em um split horizontal e executa o comando
        vim.cmd('split | resize 15 | terminal ' .. command)
    else
        print('Tipo de arquivo não suportado ou comando inválido: ' .. filetype)
    end
end

-- Mapeia <F2> para executar o arquivo atual
vim.api.nvim_set_keymap('n', '<F2>', ':lua run_file()<CR>', { noremap = true, silent = true })

local function fill_placeholders()
    -- Obtém o nome do arquivo sem a extensão
    local filename = vim.fn.expand('%:t:r')  -- %:t:r = nome do arquivo sem caminho e sem extensão
    local lines = vim.api.nvim_buf_get_lines(0, 0, -1, false)
    local datetime = os.date('%Y-%m-%d %H:%M:%S')  -- Data e horário no formato AAAA-MM-DD HH:MM:SS

    -- Verifica se os placeholders ainda existem no cabeçalho
    local has_placeholders = false
    for _, line in ipairs(lines) do
        if line:match('<%+name%+>') or line:match('<%+description%+>') then
            has_placeholders = true
            break
        end
    end

    if has_placeholders then
        -- Se ainda houver placeholders, preencha todos os campos
        local name = vim.fn.input('Nome do programa: ', filename)  -- Usa o nome do arquivo como valor padrão
        local description = vim.fn.input('Descrição: ')

        -- Substitui os placeholders no buffer
        for i, line in ipairs(lines) do
            lines[i] = line:gsub('<%+name%+>', name)
            :gsub('<%+date%+>', datetime)  -- Usa a data e horário
            :gsub('<%+update%+>', datetime)  -- Usa a data e horário
            :gsub('<%+description%+>', description)
        end
    else
        -- Se não houver placeholders, atualize apenas o campo "Update in"
        for i, line in ipairs(lines) do
            if line:match('Update in:') then
                lines[i] = line:gsub('Update in: .+', 'Update in: ' .. datetime)
                break
            end
        end
    end

    -- Aplica as alterações ao buffer
    vim.api.nvim_buf_set_lines(0, 0, -1, false, lines)
end

-- Mapeia um comando para preencher os placeholders
vim.api.nvim_create_user_command('FillHeader', fill_placeholders, {})
