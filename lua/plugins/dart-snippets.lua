return {
  {
    "L3MON4D3/LuaSnip",
    config = function()
      local ls = require("luasnip")
      local s = ls.snippet
      local t = ls.text_node
      local i = ls.insert_node

      -- Dart snippets
      ls.add_snippets("dart", {
        s("stful", {
          t("class "), i(1, "MyWidget"), t(" extends StatefulWidget {"),
          t({ "", "  const " }), i(1), t("({super.key});"),
          t({ "", "" }),
          t("  @override"),
          t({ "", "  State<" }), i(1), t("> createState() => _"), i(1), t("State();"),
          t({ "", "}" }),
          t({ "", "" }),
          t("class _"), i(1), t("State extends State<"), i(1), t("> {"),
          t({ "", "  @override" }),
          t({ "", "  Widget build(BuildContext context) {", "    return ", i(2, "Container()"), ";", "  }" }),
          t({ "", "}" }),
        }),

        s("stless", {
          t("class "), i(1, "MyWidget"), t(" extends StatelessWidget {"),
          t({ "", "  const " }), i(1), t("({super.key});"),
          t({ "", "" }),
          t("  @override"),
          t({ "", "  Widget build(BuildContext context) {", "    return ", i(2, "Container()"), ";", "  }" }),
          t({ "", "}" }),
        }),

        s("initState", {
          t("@override"),
          t({ "", "void initState() {", "  super.initState();", "  ", i(1), "", "}" }),
        }),

        s("dispose", {
          t("@override"),
          t({ "", "void dispose() {", "  ", i(1), "", "  super.dispose();", "}" }),
        }),
      })
    end,
  },
}
