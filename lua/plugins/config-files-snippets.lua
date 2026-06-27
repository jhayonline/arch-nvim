return {
    {
        "L3MON4D3/LuaSnip",
        config = function()
            local ls = require("luasnip")
            local s = ls.snippet
            local t = ls.text_node
            local i = ls.insert_node

            -- JSON snippets
            ls.add_snippets("json", {

                s("object", {
                    t("{"),
                    t({ "", "  \"" }), i(1, "key"), t("\": "), i(2, "value"),
                    t({ "", "}" }),
                }),

                s("array", {
                    t("["),
                    t({ "", "  " }), i(1, "item"),
                    t({ "", "]" }),
                }),

                s("package", {
                    t("{"),
                    t({ "", "  \"name\": \"" }), i(1, "package-name"), t("\","),
                    t({ "", "  \"version\": \"" }), i(2, "1.0.0"), t("\","),
                    t({ "", "  \"description\": \"" }), i(3, "description"), t("\","),
                    t({ "", "  \"main\": \"" }), i(4, "index.js"), t("\","),
                    t({ "", "  \"scripts\": {" }),
                    t({ "", "    \"test\": \"echo \\\"Error: no test specified\\\" && exit 1\"" }),
                    t({ "", "  }," }),
                    t({ "", "  \"keywords\": [] ," }),
                    t({ "", "  \"author\": \"\"," }),
                    t({ "", "  \"license\": \"ISC\"" }),
                    t({ "", "}" }),
                }),

            })

            -- YAML snippets
            ls.add_snippets("yaml", {

                s("object", {
                    i(1, "key"), t(": "), i(2, "value"),
                }),

                s("list", {
                    t("- "), i(1, "item"),
                }),

                s("docker", {
                    t({
                        "version: '3'",
                        "",
                        "services:",
                        "  app:",
                        "    build: .",
                        "    ports:",
                        "      - \"3000:3000\"",
                        "    environment:",
                        "      - NODE_ENV=production",
                    }),
                }),

                s("github", {
                    t({
                        "name: ",
                    }), i(1, "CI"),
                    t({
                        "",
                        "on:",
                        "  push:",
                        "    branches: [ main ]",
                        "  pull_request:",
                        "    branches: [ main ]",
                        "",
                        "jobs:",
                        "  build:",
                        "    runs-on: ubuntu-latest",
                        "    steps:",
                        "      - uses: actions/checkout@v2",
                    }),
                }),

            })

            -- TOML snippets
            ls.add_snippets("toml", {

                s("table", {
                    t("["),
                    i(1, "table-name"),
                    t("]"),
                }),

                s("value", {
                    i(1, "key"), t(" = "), i(2, "value"),
                }),

                s("cargo", {
                    t({
                        "[package]",
                    }),
                    t({ "", "name = \"" }), i(1, "crate-name"), t("\""),
                    t({ "", "version = \"" }), i(2, "0.1.0"), t("\""),
                    t({ "", "edition = \"" }), i(3, "2021"), t("\""),
                    t({ "", "", "[dependencies]" }),
                }),

                s("array", {
                    i(1, "key"), t(" = ["),
                    t({ "", "  " }), i(2, "value"),
                    t({ "", "]" }),
                }),

            })
        end,
    },
}
