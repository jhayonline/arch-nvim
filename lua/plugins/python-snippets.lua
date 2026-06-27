return {
    {
        "L3MON4D3/LuaSnip",
        config = function()
            local ls = require("luasnip")
            local s = ls.snippet
            local t = ls.text_node
            local i = ls.insert_node

            -- Python snippets
            ls.add_snippets("python", {

                s("def", {
                    t("def "), i(1, "function_name"),
                    t("("), i(2, "params"), t("):"),
                    t({ "", "    " }), i(0),
                }),

                s("class", {
                    t("class "), i(1, "ClassName"), t(":"),
                    t({ "", "    " }), i(0),
                }),

                s("init", {
                    t("def __init__(self"), i(1, ", params"), t("):"),
                    t({ "", "    super().__init__()" }),
                    t({ "", "    " }), i(0),
                }),

                s("main", {
                    t({ "if __name__ == '__main__':", "    " }),
                    i(0),
                }),

                s("for", {
                    t("for "), i(1, "item"),
                    t(" in "), i(2, "iterable"), t(":"),
                    t({ "", "    " }), i(3),
                }),

                s("fori", {
                    t("for "), i(1, "i"),
                    t(" in range("), i(2, "len"), t("):"),
                    t({ "", "    " }), i(3),
                }),

                s("if", {
                    t("if "), i(1, "condition"), t(":"),
                    t({ "", "    " }), i(2),
                }),

                s("else", {
                    t("else:"),
                    t({ "", "    " }), i(1),
                }),

                s("elif", {
                    t("elif "), i(1, "condition"), t(":"),
                    t({ "", "    " }), i(2),
                }),

                s("try", {
                    t("try:"),
                    t({ "", "    " }), i(1),
                    t({ "", "except " }), i(2, "Exception"),
                    t(" as "), i(3, "e"), t(":"),
                    t({ "", "    " }), i(4),
                }),

                s("tryf", {
                    t("try:"),
                    t({ "", "    " }), i(1),
                    t({ "", "except " }), i(2, "Exception"),
                    t(" as "), i(3, "e"), t(":"),
                    t({ "", "    " }), i(4),
                    t({ "", "finally:" }),
                    t({ "", "    " }), i(5),
                }),

                s("with", {
                    t("with "), i(1, "context"),
                    t(" as "), i(2, "var"), t(":"),
                    t({ "", "    " }), i(3),
                }),

                s("imp", {
                    t("import "), i(1, "module"),
                    i(0),
                }),

                s("from", {
                    t("from "), i(1, "module"),
                    t(" import "), i(2, "name"),
                    i(0),
                }),

                s("print", {
                    t("print("), i(1, "value"), t(")"),
                }),

                s("listcomp", {
                    t("["), i(1, "expr"),
                    t(" for "), i(2, "item"),
                    t(" in "), i(3, "iterable"), t("]"),
                }),

                s("dictcomp", {
                    t("{"), i(1, "key"), t(": "),
                    i(2, "value"),
                    t(" for "), i(3, "item"),
                    t(" in "), i(4, "iterable"), t("}"),
                }),

                s("lambda", {
                    t("lambda "), i(1, "x"),
                    t(": "), i(2, "expression"),
                }),

            })
        end,
    },
}
