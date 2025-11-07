local cmp = require("cmp")
local luasnip = require("luasnip")

-- Mapeamentos para autocompletar
cmp.setup({
    snippet = {
        expand = function(args)
            luasnip.lsp_expand(args.body)  -- Expande os snippets
        end,
    },
    mapping = {
        ["<Tab>"] = cmp.mapping(function(fallback)
            if cmp.visible() then
                cmp.select_next_item()  -- Seleciona o próximo item
            elseif luasnip.expand_or_jumpable() then
                luasnip.expand_or_jump()  -- Expande ou pula o snippet
            else
                fallback()  -- Se nada, usa o fallback
            end
        end, { "i", "s" }),

        ["<S-Tab>"] = cmp.mapping(function(fallback)
            if cmp.visible() then
                cmp.select_prev_item()  -- Seleciona o item anterior
            elseif luasnip.jumpable(-1) then
                luasnip.jump(-1)  -- Volta no snippet
            else
                fallback()  -- Se nada, usa o fallback
            end
        end, { "i", "s" }),
    },
    sources = cmp.config.sources({
        { name = "luasnip" }, -- Snippets LuaSnip
        { name = "buffer" },  -- Autocompletar do buffer
        { name = "path" },    -- Autocompletar caminho
    }),
})

-- Ativa o autocomplete Omni para arquivos .tex
vim.cmd([[
autocmd FileType tex setlocal omnifunc=vimtex#complete#omnifunc
]])

