return {
  {
    "L3MON4D3/LuaSnip",
    config = function()
      local ls = require("luasnip")
      local s = ls.snippet
      local t = ls.text_node
      local i = ls.insert_node

      -- C# snippets
      ls.add_snippets("cs", {

        s("main", {
          t({ "public static void Main(string[] args)", "{", "    " }),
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
          t("("), i(2, "parameters"), t(");"),
        }),

        s("prop", {
          t("public "), i(1, "string"),
          t(" "), i(2, "PropertyName"),
          t(" { get; set; }"),
        }),

        s("propfull", {
          t("private "), i(1, "string"),
          t(" _"), i(2, "field"), t(";"),
          t({ "", "" }),
          t("public "), i(1),
          t(" "), i(3, "PropertyName"), t(" {"),
          t({ "", "    get { return _" }), i(2), t("; }"),
          t({ "", "    set { _" }), i(2), t(" = value; }"),
          t({ "", "}" }),
        }),

        s("ctor", {
          t("public "), i(1, "ClassName"),
          t("() {"),
          t({ "", "    " }), i(2),
          t({ "", "}" }),
        }),

        -- TRY / CATCH
        s("try", {
          t("try {"),
          t({ "", "    " }), i(1),
          t({ "", "} catch (" }), i(2, "Exception"),
          t(" "), i(3, "ex"), t(") {"),
          t({ "", "    " }), i(4),
          t({ "", "}" }),
        }),

        s("tryf", {
          t("try {"),
          t({ "", "    " }), i(1),
          t({ "", "} catch (" }), i(2, "Exception"),
          t(" "), i(3, "ex"), t(") {"),
          t({ "", "    " }), i(4),
          t({ "", "} finally {" }),
          t({ "", "    " }), i(5),
          t({ "", "}" }),
        }),

        s("foreach", {
          t("foreach (var "), i(1, "item"),
          t(" in "), i(2, "collection"), t(") {"),
          t({ "", "    " }), i(3),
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

        s("if", {
          t("if ("), i(1, "condition"), t(") {"),
          t({ "", "    " }), i(2),
          t({ "", "}" }),
        }),

        s("else", {
          t("else {"),
          t({ "", "    " }), i(1),
          t({ "", "}" }),
        }),

        s("switch", {
          t("switch ("), i(1, "expression"), t(") {"),
          t({ "", "    case " }), i(2), t(":"),
          t({ "", "        " }), i(3), t(";"),
          t({ "", "        break;" }),
          t({ "", "    default:" }),
          t({ "", "        " }), i(4), t(";"),
          t({ "", "        break;" }),
          t({ "", "}" }),
        }),

        s("console", {
          t("Console.WriteLine("), i(1), t(");"),
        }),

        s("cw", {
          t("Console.WriteLine("), i(1), t(");"),
        }),
      })
    end,
  },
}
