return {
    {
        "L3MON4D3/LuaSnip",
        config = function()
            local ls = require("luasnip")
            local s = ls.snippet
            local t = ls.text_node
            local i = ls.insert_node

            ls.add_snippets("javascriptreact", {

                s("rfc", {
                    t("import React from 'react';"),
                    t({ "", "" }),
                    t("const "), i(1, "ComponentName"), t(" = () => {"),
                    t({ "", "  return (" }),
                    t({ "", "    <div>" }),
                    t({ "", "      " }), i(2),
                    t({ "", "    </div>" }),
                    t({ "", "  );" }),
                    t({ "", "};" }),
                    t({ "", "" }),
                    t("export default "), i(1), t(";"),
                }),

                s("rcc", {
                    t("import React, { Component } from 'react';"),
                    t({ "", "" }),
                    t("class "), i(1, "ComponentName"), t(" extends Component {"),
                    t({ "", "  render() {" }),
                    t({ "", "    return (" }),
                    t({ "", "      <div>" }),
                    t({ "", "        " }), i(2),
                    t({ "", "      </div>" }),
                    t({ "", "    );" }),
                    t({ "", "  }" }),
                    t({ "", "}" }),
                    t({ "", "" }),
                    t("export default "), i(1), t(";"),
                }),

                s("useState", {
                    t("const ["), i(1, "state"),
                    t(", set"), i(2, "setState"),
                    t("] = useState("), i(3, "initialValue"), t(");"),
                }),

                s("useEffect", {
                    t("useEffect(() => {"),
                    t({ "", "  " }), i(1),
                    t({ "", "}, [" }), i(2), t("]);"),
                }),

                s("map", {
                    t("{"), i(1, "items"),
                    t(".map((item, index) => ("),
                    t({ "", "  <" }), i(2, "div"),
                    t(" key={index}>"),
                    t({ "", "    " }), i(3),
                    t({ "", "  </" }), i(2), t(">"),
                    t({ "", "))}" }),
                }),

            })

            -- TypeScript React (.tsx) specific snippets
            ls.add_snippets("typescriptreact", {

                s("tsfc", {
                    t({ "import React from 'react';", "", "interface " }),
                    i(1, "ComponentName"),
                    t("Props {", "  "),
                    i(2),
                    t({ "", "}", "", "const " }),
                    i(1),
                    t(": React.FC<"),
                    i(1),
                    t("Props> = ({ "),
                    i(3),
                    t(" }) => {", "  return (", "    <div>", "      "),
                    i(4),
                    t({ "", "    </div>", "  );", "};", "", "export default " }),
                    i(1),
                    t(";"),
                }),

                s("tsstate", {
                    t("const ["),
                    i(1, "state"),
                    t(", set"),
                    i(1),
                    t("] = useState<"),
                    i(2, "string"),
                    t(">("),
                    i(3, "''"),
                    t(");"),
                }),

                s("tsstateobj", {
                    t("interface "),
                    i(1, "State"),
                    t(" {"),
                    t({ "", "  " }), i(2),
                    t({ ": any", "}", "", "const [" }),
                    i(3, "state"),
                    t(", set"),
                    i(3),
                    t("] = useState<"),
                    i(1),
                    t(">({"),
                    t({ "", "  " }), i(4),
                    t({ "", "});" }),
                }),

                s("tsref", {
                    t("const "),
                    i(1, "refName"),
                    t(" = useRef<HTML"),
                    i(2, "Div"),
                    i(3, "Element"),
                    t(">(null);"),
                }),

                s("tsclick", {
                    t("const handleClick = (event: React.MouseEvent<HTML"),
                    i(1, "Button"),
                    t("Element>) => {"),
                    t({ "", "  " }), i(2),
                    t({ "", "};" }),
                }),

                s("tschange", {
                    t("const handleChange = (event: React.ChangeEvent<HTML"),
                    i(1, "Input"),
                    t("Element>) => {"),
                    t({ "", "  " }), i(2),
                    t({ "", "};" }),
                }),

                s("tssubmit", {
                    t("const handleSubmit = (event: React.FormEvent<HTMLFormElement>) => {"),
                    t({ "", "  event.preventDefault();" }),
                    t({ "", "  " }), i(1),
                    t({ "", "};" }),
                }),

            })
        end,
    },
}
