return {
  {
    "L3MON4D3/LuaSnip",
    config = function()
      local ls = require("luasnip")
      local s = ls.snippet
      local t = ls.text_node
      local i = ls.insert_node

      -- HTML snippets
      ls.add_snippets("html", {
        s("html5", {
          t("<!DOCTYPE html>"),
          t({ "", "<html lang=\"en\">" }),
          t({ "", "<head>" }),
          t({ "", "  <meta charset=\"UTF-8\">" }),
          t({ "", "  <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">" }),
          t({ "", "  <title>" }), i(1, "Document"), t("</title>"),
          t({ "", "</head>" }),
          t({ "", "<body>" }),
          t({ "", "  " }), i(0),
          t({ "", "</body>" }),
          t({ "", "</html>" }),
        }),

        s("link", {
          t("<link rel=\"stylesheet\" href=\""), i(1, "style.css"), t("\">"),
        }),

        s("script", {
          t("<script src=\""), i(1, "script.js"), t("\"></script>"),
        }),

        s("img", {
          t("<img src=\""), i(1, "image.jpg"), t("\" alt=\""), i(2, "description"), t("\">"),
        }),

        s("div", {
          t("<div class=\""), i(1, "container"), t("\">"),
          t({ "", "  " }), i(0),
          t({ "", "</div>" }),
        }),

        s("container", {
          t("<div class=\"container\">"),
          t({ "", "  " }), i(0),
          t({ "", "</div>" }),
        }),
      })

      -- CSS snippets
      ls.add_snippets("css", {
        s("flex", {
          t("display: flex;"),
          t({ "", "justify-content: " }), i(1, "center"), t(";"),
          t({ "", "align-items: " }), i(2, "center"), t(";"),
        }),

        s("grid", {
          t("display: grid;"),
          t({ "", "grid-template-columns: " }), i(1, "1fr 1fr"), t(";"),
          t({ "", "gap: " }), i(2, "20px"), t(";"),
        }),

        s("btn", {
          t(".btn {"),
          t({ "", "  display: inline-block;" }),
          t({ "", "  padding: " }), i(1, "10px 20px"), t(";"),
          t({ "", "  background-color: " }), i(2, "#007bff"), t(";"),
          t({ "", "  color: " }), i(3, "#fff"), t(";"),
          t({ "", "  text-decoration: none;" }),
          t({ "", "  border-radius: " }), i(4, "5px"), t(";"),
          t({ "", "}" }),
        }),
      })
    end,
  },
}
