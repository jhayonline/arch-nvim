return {
  {
    "L3MON4D3/LuaSnip",
    config = function()
      local ls = require("luasnip")
      local s = ls.snippet
      local t = ls.text_node
      local i = ls.insert_node

      -- Java snippets
      ls.add_snippets("java", {

        s("main", {
          t({ "public static void main(String[] args) {", "    " }),
          i(1),
          t({ "", "}" }),
        }),

        s("class", {
          t("public class "), i(1, "ClassName"), t(" {"),
          t({ "", "    " }), i(0),
          t({ "", "}" }),
        }),

        s("interface", {
          t("public interface "), i(1, "InterfaceName"), t(" {"),
          t({ "", "    " }), i(0),
          t({ "", "}" }),
        }),

        s("enum", {
          t("public enum "), i(1, "EnumName"), t(" {"),
          t({ "", "    " }), i(2),
          t({ "", "}" }),
        }),

        s("record", {
          t("public record "), i(1, "RecordName"),
          t("("), i(2, "parameters"), t(") {"),
          t({ "", "    " }), i(0),
          t({ "", "}" }),
        }),

        s("psvm", {
          t({ "public static void main(String[] args) {", "    " }),
          i(1),
          t({ "", "}" }),
        }),

        s("sout", {
          t("System.out.println("), i(1), t(");"),
        }),

        s("soutv", {
          t('System.out.println("'),
          i(1),
          t(' = " + '),
          i(2),
          t(");"),
        }),

        s("if", {
          t("if ("), i(1, "condition"), t(") {"),
          t({ "", "    " }), i(2),
          t({ "", "}" }),
        }),

        s("else", {
          t("} else {"),
          t({ "", "    " }), i(1),
          t({ "", "}" }),
        }),

        s("for", {
          t("for (int "), i(1, "i"),
          t(" = 0; "), i(2, "i"),
          t(" < "), i(3, "n"),
          t("; "), i(2), t("++) {"),
          t({ "", "    " }), i(4),
          t({ "", "}" }),
        }),

        s("foreach", {
          t("for ("), i(1, "Type"), t(" "),
          i(2, "item"), t(" : "),
          i(3, "collection"), t(") {"),
          t({ "", "    " }), i(4),
          t({ "", "}" }),
        }),

        s("try", {
          t("try {"),
          t({ "", "    " }), i(1),
          t({ "", "} catch (" }), i(2, "Exception"),
          t(" "), i(3, "e"), t(") {"),
          t({ "", "    " }), i(4),
          t({ "", "}" }),
        }),

        s("tryf", {
          t("try {"),
          t({ "", "    " }), i(1),
          t({ "", "} catch (" }), i(2, "Exception"),
          t(" "), i(3, "e"), t(") {"),
          t({ "", "    " }), i(4),
          t({ "", "} finally {" }),
          t({ "", "    " }), i(5),
          t({ "", "}" }),
        }),

        s("opt", {
          t("Optional<"), i(1, "Type"), t("> "),
          i(2, "value"),
          t(" = Optional.ofNullable("),
          i(3),
          t(");"),
        }),
      })
    end,
  },
}
