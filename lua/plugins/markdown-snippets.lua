return {
    {
        "L3MON4D3/LuaSnip",
        config = function()
            local ls = require("luasnip")
            local s = ls.snippet
            local t = ls.text_node
            local i = ls.insert_node

            ls.add_snippets("markdown", {

                s("code", {
                    t("```"), i(1, "language"),
                    t({ "", "" }),
                    i(2),
                    t({ "", "```" }),
                }),

                s("codejs", {
                    t("```javascript"),
                    t({ "", "" }),
                    i(1),
                    t({ "", "```" }),
                }),

                s("codepy", {
                    t("```python"),
                    t({ "", "" }),
                    i(1),
                    t({ "", "```" }),
                }),

                s("codebash", {
                    t("```bash"),
                    t({ "", "" }),
                    i(1),
                    t({ "", "```" }),
                }),

                s("table", {
                    t("| Header 1 | Header 2 | Header 3 |"),
                    t({ "", "|----------|----------|----------|" }),
                    t({ "", "| " }), i(1),
                    t(" | "), i(2),
                    t(" | "), i(3),
                    t(" |"),
                }),

                s("link", {
                    t("["), i(1, "text"), t("]("), i(2, "url"), t(")"),
                }),

                s("img", {
                    t("!["), i(1, "alt"), t("]("), i(2, "image.png"), t(")"),
                }),

                s("bold", {
                    t("**"), i(1, "bold text"), t("**"),
                }),

                s("italic", {
                    t("*"), i(1, "italic text"), t("*"),
                }),

                s("code_inline", {
                    t("`"), i(1, "code"), t("`"),
                }),

                s("h1", {
                    t("# "), i(1, "Heading 1"),
                    t({ "", "" }),
                    i(2),
                }),

                s("h2", {
                    t("## "), i(1, "Heading 2"),
                    t({ "", "" }),
                    i(2),
                }),

                s("h3", {
                    t("### "), i(1, "Heading 3"),
                    t({ "", "" }),
                    i(2),
                }),

                s("list", {
                    t("- "), i(1, "item"),
                    t({ "", "- " }), i(2),
                }),

                s("numlist", {
                    t("1. "), i(1, "item"),
                    t({ "", "2. " }), i(2),
                }),

                s("todo", {
                    t("- [ ] "), i(1, "task"),
                }),

                s("done", {
                    t("- [x] "), i(1, "completed task"),
                }),

                s("quote", {
                    t("> "), i(1, "quoted text"),
                    t({ "", "> " }), i(2),
                }),

                s("hr", {
                    t("---"),
                }),

                s("footnote", {
                    t("[^"), i(1, "1"), t("]: "), i(2, "Footnote text"),
                }),

                s("math", {
                    t("$$"),
                    t({ "", "" }),
                    i(1, "math expression"),
                    t({ "", "" }),
                    t("$$"),
                }),

                s("math_inline", {
                    t("$"), i(1, "math"), t("$"),
                }),

                s("details", {
                    t("<details>"),
                    t({ "", "<summary>" }), i(1, "Click to expand"),
                    t({ "", "</summary>", "" }),
                    i(2),
                    t({ "", "</details>" }),
                }),

            })
        end,
    },
}
