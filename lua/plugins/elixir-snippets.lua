return {
    {
        "L3MON4D3/LuaSnip",
        config = function()
            local ls = require("luasnip")
            local s = ls.snippet
            local t = ls.text_node
            local i = ls.insert_node

            -- Elixir snippets
            ls.add_snippets("elixir", {

                s("def", {
                    t("def "), i(1, "function_name"),
                    t("("), i(2, "params"), t(") do"),
                    t({ "", "  " }), i(3),
                    t({ "", "end" }),
                }),

                s("defp", {
                    t("defp "), i(1, "function_name"),
                    t("("), i(2, "params"), t(") do"),
                    t({ "", "  " }), i(3),
                    t({ "", "end" }),
                }),

                s("defmodule", {
                    t("defmodule "), i(1, "ModuleName"),
                    t(" do"),
                    t({ "", "  " }), i(2),
                    t({ "", "end" }),
                }),

                s("defstruct", {
                    t("defstruct "), i(1, "[:field1, :field2]"),
                }),

                s("defimpl", {
                    t("defimpl "), i(1, "ProtocolName"),
                    t(", for: "), i(2, "Type"), t(" do"),
                    t({ "", "  " }), i(3),
                    t({ "", "end" }),
                }),

                s("defprotocol", {
                    t("defprotocol "), i(1, "ProtocolName"),
                    t(" do"),
                    t({ "", "  " }), i(2),
                    t({ "", "end" }),
                }),

                s("test", {
                    t("test \""),
                    i(1, "description"),
                    t("\" do"),
                    t({ "", "  " }), i(2),
                    t({ "", "end" }),
                }),

                s("assert", {
                    t("assert "), i(1, "expression"),
                }),

                s("assert_eq", {
                    t("assert "), i(1, "expected"),
                    t(" == "), i(2, "actual"),
                }),

                s("case", {
                    t("case "), i(1, "value"),
                    t(" do"),
                    t({ "", "  " }), i(2, "pattern"), t(" -> "), i(3),
                    t({ "", "end" }),
                }),

                s("cond", {
                    t("cond do"),
                    t({ "", "  " }), i(1, "condition"), t(" -> "), i(2),
                    t({ "", "  true -> " }), i(3),
                    t({ "", "end" }),
                }),

                s("if", {
                    t("if "), i(1, "condition"),
                    t(" do"),
                    t({ "", "  " }), i(2),
                    t({ "", "end" }),
                }),

                s("unless", {
                    t("unless "), i(1, "condition"),
                    t(" do"),
                    t({ "", "  " }), i(2),
                    t({ "", "end" }),
                }),

                s("with", {
                    t("with "), i(1, "pattern <- expression"),
                    t(" do"),
                    t({ "", "  " }), i(2),
                    t({ "", "end" }),
                }),

                s("alias", {
                    t("alias "), i(1, "ModuleName"),
                }),

                s("import", {
                    t("import "), i(1, "ModuleName"),
                }),

                s("require", {
                    t("require "), i(1, "ModuleName"),
                }),

                s("use", {
                    t("use "), i(1, "ModuleName"),
                }),

                s("pipe", {
                    t("|> "), i(1, "function_call"),
                }),

                s("socket", {
                    t("{:ok, socket} = "), i(1, "expression"),
                }),

                s("error", {
                    t("{:error, "), i(1, "reason"), t("}"),
                }),

                s("ok", {
                    t("{:ok, "), i(1, "value"), t("}"),
                }),
            })

            -- HEEX snippets
            ls.add_snippets("heex", {

                s("div", {
                    t("<div class=\""), i(1, "class"), t("\">"),
                    t({ "", "  " }), i(2),
                    t({ "", "</div>" }),
                }),

                s("if", {
                    t("<%= if "), i(1, "condition"), t(" do %>"),
                    t({ "", "  " }), i(2),
                    t({ "", "<% end %>" }),
                }),

                s("for", {
                    t("<%= for "), i(1, "item"),
                    t(" <- "), i(2, "items"), t(" do %>"),
                    t({ "", "  " }), i(3),
                    t({ "", "<% end %>" }),
                }),

            })
        end,
    },
}
