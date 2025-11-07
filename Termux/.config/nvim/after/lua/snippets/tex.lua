local ls = require("luasnip")
local s = ls.snippet
local t = ls.text_node
local i = ls.insert_node
local f = ls.function_node

local envs = {
    fig = "figure",
    tab = "table",
    eq = "equation",
    ali = "align",
    ite = "itemize",
    enum = "enumerate",
}

ls.add_snippets("tex", {
    -- Snippet genérico para qualquer ambiente LaTeX
    s({ trig = "env (%w+)", regTrig = true }, {
        f(function(_, snip)
            return "\\begin{" .. (envs[snip.captures[1]] or snip.captures[1]) .. "}"
        end, {}),
        t({ "", "\t" }), i(1, "conteúdo"),
        t({ "", "\\end{" }),
        f(function(_, snip)
            return (envs[snip.captures[1]] or snip.captures[1]) .. "}"
        end, {}),
    }),
})

