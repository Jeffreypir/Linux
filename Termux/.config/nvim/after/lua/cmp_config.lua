local cmp = require("cmp")

cmp.setup({
    sources = cmp.config.sources({
        { name = "omni" },    -- Habilita o autocomplete de \cite{}
        { name = "luasnip" }, -- Snippets LaTeX
        { name = "buffer" },  -- Autocompletar do buffer
        { name = "path" },    -- Autocompletar caminho
    }),
})

