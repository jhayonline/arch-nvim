return {
    {
        "L3MON4D3/LuaSnip",
        config = function()
            local ls = require("luasnip")
            local s = ls.snippet
            local t = ls.text_node
            local i = ls.insert_node

            -- CSS snippets
            ls.add_snippets("css", {

                s("reset", {
                    t({ "* {", "  margin: 0;", "  padding: 0;", "  box-sizing: border-box;", "}" }),
                }),

                s("flex-center", {
                    t({ "display: flex;", "justify-content: center;", "align-items: center;" }),
                }),

                s("flex-between", {
                    t({ "display: flex;", "justify-content: space-between;", "align-items: center;" }),
                }),

                s("grid-center", {
                    t({ "display: grid;", "place-items: center;" }),
                }),

                s("grid-2col", {
                    t({ "display: grid;", "grid-template-columns: repeat(2, 1fr);", "gap: 1rem;" }),
                }),

                s("grid-3col", {
                    t({ "display: grid;", "grid-template-columns: repeat(3, 1fr);", "gap: 1rem;" }),
                }),

                s("absolute-center", {
                    t({ "position: absolute;", "top: 50%;", "left: 50%;", "transform: translate(-50%, -50%);" }),
                }),

                s("btn", {
                    t({ ".btn {", "  display: inline-block;", "  padding: 0.5rem 1rem;", "  border: none;",
                        "  border-radius: 0.25rem;", "  cursor: pointer;", "  transition: all 0.3s ease;", "}" }),
                }),

                s("card", {
                    t({ ".card {", "  background: white;", "  border-radius: 0.5rem;", "  padding: 1rem;",
                        "  box-shadow: 0 2px 4px rgba(0,0,0,0.1);", "}" }),
                }),

                s("media", {
                    t("@media (max-width: 768px) {"),
                    t({ "", "  " }), i(1),
                    t({ "", "}" }),
                }),

                s("keyframes", {
                    t("@keyframes "), i(1, "animation-name"), t(" {"),
                    t({ "", "  0% { " }), i(2), t(" }"),
                    t({ "", "  100% { " }), i(3), t(" }"),
                    t({ "", "}" }),
                }),

                s("container", {
                    t({ ".container {", "  max-width: 1200px;", "  margin: 0 auto;", "  padding: 0 1rem;", "}" }),
                }),

                s("scrollbar", {
                    t({
                        "::-webkit-scrollbar {",
                        "  width: 8px;",
                        "}",
                        "",
                        "::-webkit-scrollbar-track {",
                        "  background: #f1f1f1;",
                        "}",
                        "",
                        "::-webkit-scrollbar-thumb {",
                        "  background: #888;",
                        "  border-radius: 4px;",
                        "}",
                        "",
                        "::-webkit-scrollbar-thumb:hover {",
                        "  background: #555;",
                        "}",
                    }),
                }),

            })

            -- SCSS snippets
            ls.add_snippets("scss", {

                s("mixin", {
                    t("@mixin "), i(1, "mixin-name"), t(" {"),
                    t({ "", "  " }), i(2),
                    t({ "", "}" }),
                }),

                s("include", {
                    t("@include "), i(1, "mixin-name"), t(";"),
                }),

                s("variable", {
                    t("$"), i(1, "variable-name"), t(": "), i(2, "value"), t(";"),
                }),

                s("extend", {
                    t("@extend ."), i(1, "class-name"), t(";"),
                }),

                s("for", {
                    t("@for $i from 1 through "), i(1, "10"), t(" {"),
                    t({ "", "  .item-#{$i} {", "    width: 10px * $i;", "  }" }),
                    t({ "", "}" }),
                }),

                s("each", {
                    t({
                        "$colors: (primary: blue, secondary: gray);",
                        "",
                        "@each $name, $color in $colors {",
                        "  .btn-#{$name} {",
                        "    background-color: $color;",
                        "  }",
                        "}",
                    }),
                }),

            })
        end,
    },
}
