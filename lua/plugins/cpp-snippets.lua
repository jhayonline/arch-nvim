return {
  {
    "L3MON4D3/LuaSnip",
    config = function()
      local ls = require("luasnip")
      local s = ls.snippet
      local t = ls.text_node
      local i = ls.insert_node

      -- C/C++ snippets
      ls.add_snippets("cpp", {
        s("main", {
          t({ "#include <iostream>", "", "int main() {", "    " }),
          i(1),
          t({ "", "    return 0;", "}" }),
        }),

        s("mainc", {
          t({ "#include <stdio.h>", "", "int main() {", "    " }),
          i(1),
          t({ "", "    return 0;", "}" }),
        }),

        s("class", {
          t("class "), i(1, "ClassName"), t(" {"),
          t({ "", "public:" }),
          t({ "", "    " }), i(2, "ClassName"), t("();"),
          t({ "", "    ~" }), i(2), t("();"),
          t({ "", "", "private:" }),
          t({ "", "    " }), i(3),
          t({ "", "};" }),
        }),

        s("struct", {
          t("struct "), i(1, "StructName"), t(" {"),
          t({ "", "    " }), i(2),
          t({ "", "};" }),
        }),

        s("for", {
          t("for (int "), i(1, "i"), t(" = 0; "),
          i(1), t(" < "), i(2, "n"),
          t("; ++"), i(1), t(") {"),
          t({ "", "    " }), i(3),
          t({ "", "}" }),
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

        s("vector", {
          t({ "#include <vector>", "", "std::vector<" }),
          i(1, "int"),
          t("> "),
          i(2, "vec"),
          t(";"),
        }),

        s("cout", {
          t("std::cout << "),
          i(1, "\"\""),
          t(" << std::endl;"),
        }),

        s("printf", {
          t('printf("'), i(1, "%s\\n"), t('", '), i(2), t(");"),
        }),
      })

      -- C snippets
      ls.add_snippets("c", {
        s("main", {
          t({ "#include <stdio.h>", "#include <stdlib.h>", "", "int main(int argc, char *argv[]) {", "    " }),
          i(1),
          t({ "", "    return 0;", "}" }),
        }),

        s("for", {
          t("for (int "), i(1, "i"), t(" = 0; "),
          i(1), t(" < "), i(2, "n"),
          t("; ++"), i(1), t(") {"),
          t({ "", "    " }), i(3),
          t({ "", "}" }),
        }),

        s("printf", {
          t('printf("'), i(1, "%s\\n"), t('", '), i(2), t(");"),
        }),

        s("scanf", {
          t('scanf("'), i(1, "%d"), t('", &'), i(2), t(");"),
        }),
      })
    end,
  },
}
