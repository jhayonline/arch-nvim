return {
    {
        "L3MON4D3/LuaSnip",
        config = function()
            local ls = require("luasnip")
            local s = ls.snippet
            local t = ls.text_node
            local i = ls.insert_node

            ls.add_snippets("bash", {

                s("shebang", {
                    t("#!/bin/bash"),
                    t({ "", "" }),
                    i(1),
                }),

                s("function", {
                    t("function "), i(1, "function_name"),
                    t({ "() {", "    " }),
                    i(2),
                    t({ "", "}" }),
                }),

                s("if", {
                    t("if [ "), i(1, "condition"),
                    t(" ]; then"),
                    t({ "", "    " }), i(2),
                    t({ "", "fi" }),
                }),

                s("if_else", {
                    t("if [ "), i(1, "condition"),
                    t(" ]; then"),
                    t({ "", "    " }), i(2),
                    t({ "", "else", "    " }), i(3),
                    t({ "", "fi" }),
                }),

                s("elif", {
                    t("if [ "), i(1, "condition1"),
                    t(" ]; then"),
                    t({ "", "    " }), i(2),

                    t({ "", "elif [ " }), i(3, "condition2"),
                    t(" ]; then"),
                    t({ "", "    " }), i(4),

                    t({ "", "else", "    " }), i(5),
                    t({ "", "fi" }),
                }),

                s("for", {
                    t("for "), i(1, "var"),
                    t(" in "), i(2, "list"),
                    t("; do"),
                    t({ "", "    " }), i(3),
                    t({ "", "done" }),
                }),

                s("forc", {
                    t("for (( "), i(1, "i=0"),
                    t("; "), i(2, "i<10"),
                    t("; "), i(3, "i++"),
                    t(" )); do"),
                    t({ "", "    " }), i(4),
                    t({ "", "done" }),
                }),

                s("while", {
                    t("while [ "), i(1, "condition"),
                    t(" ]; do"),
                    t({ "", "    " }), i(2),
                    t({ "", "done" }),
                }),

                s("until", {
                    t("until [ "), i(1, "condition"),
                    t(" ]; do"),
                    t({ "", "    " }), i(2),
                    t({ "", "done" }),
                }),

                s("case", {
                    t("case "), i(1, "$variable"),
                    t(" in"),

                    t({ "", "    " }), i(2, "pattern1"), t(")"),
                    t({ "", "        " }), i(3),
                    t({ "", "        ;;" }),

                    t({ "", "    " }), i(4, "pattern2"), t(")"),
                    t({ "", "        " }), i(5),
                    t({ "", "        ;;" }),

                    t({ "", "    * )" }),
                    t({ "", "        " }), i(6),
                    t({ "", "        ;;" }),

                    t({ "", "esac" }),
                }),

                s("read", {
                    t('read -p "'), i(1, "Enter value: "),
                    t('" '), i(2, "variable"),
                }),

                s("echo", {
                    t('echo "'), i(1, "message"), t('"'),
                }),

                s("error", {
                    t('echo "Error: '), i(1, "message"),
                    t('" >&2'),
                    t({ "", "exit 1" }),
                }),

                s("check_file", {
                    t("if [ -f "), i(1, "file.txt"),
                    t(" ]; then"),
                    t({ "", "    echo \"File exists\"" }),
                    t({ "", "else", "    echo \"File not found\"" }),
                    t({ "", "fi" }),
                }),

                s("check_dir", {
                    t("if [ -d "), i(1, "directory"),
                    t(" ]; then"),
                    t({ "", "    echo \"Directory exists\"" }),
                    t({ "", "else", "    echo \"Directory not found\"" }),
                    t({ "", "fi" }),
                }),

                s("args", {
                    t({
                        "#!/bin/bash",
                        "",
                        "while [[ $# -gt 0 ]]; do",
                        "    case $1 in",
                        "        -h|--help)",
                        "            echo \"Usage: $0 [options]\"",
                        "            exit 0",
                        "            ;;",
                        "        *)",
                        "            echo \"Unknown option: $1\"",
                        "            exit 1",
                        "            ;;",
                        "    esac",
                        "    shift",
                        "done",
                    }),
                }),

                s("try", {
                    t("if "), i(1, "command"),
                    t(" 2>/dev/null; then"),
                    t({ "", "    echo \"Success\"" }),
                    t({ "", "else", "    echo \"Failed\"" }),
                    t({ "", "fi" }),
                }),

                s("temp_file", {
                    t("temp_file=$(mktemp)"),
                    t({ "", "trap 'rm -f \"$temp_file\"' EXIT" }),
                    t({ "", "" }),
                    i(1),
                }),

            })
        end,
    },
}
