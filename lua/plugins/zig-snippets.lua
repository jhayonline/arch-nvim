return {
  {
    "L3MON4D3/LuaSnip",
    config = function()
      local ls = require("luasnip")
      local s = ls.snippet
      local t = ls.text_node
      local i = ls.insert_node

      -- Zig snippets
      ls.add_snippets("zig", {

        s("main", {
          t({"const std = @import(\"std\");", "", "pub fn main() !void {", "    "}),
          i(1),
          t({"", "}"}),
        }),

        s("test", {
          t("test \""),
          i(1, "description"),
          t("\" {"),
          t({"", "    "}),
          i(2),
          t({"", "}"}),
        }),

        s("fn", {
          t("fn "), i(1, "function_name"),
          t("("), i(2, "params"), t(") "),
          i(3, "!void"),
          t(" {"),
          t({"", "    "}), i(4),
          t({"", "}"}),
        }),

        s("struct", {
          t("const "), i(1, "StructName"),
          t(" = struct {"),
          t({"", "    "}), i(2),
          t({"", "};"}),
        }),

        s("enum", {
          t("const "), i(1, "EnumName"),
          t(" = enum {"),
          t({"", "    "}), i(2),
          t({"", "};"}),
        }),

        s("union", {
          t("const "), i(1, "UnionName"),
          t(" = union {"),
          t({"", "    "}), i(2),
          t({"", "};"}),
        }),

        s("if", {
          t("if ("), i(1, "condition"), t(") {"),
          t({"", "    "}), i(2),
          t({"", "}"}),
        }),

        s("else", {
          t("} else {"),
          t({"", "    "}), i(1),
          t({"", "}"}),
        }),

        s("for", {
          t("for ("), i(1, "items"),
          t(") |"), i(2, "item"), t("| {"),
          t({"", "    "}), i(3),
          t({"", "}"}),
        }),

        s("while", {
          t("while ("), i(1, "condition"), t(") {"),
          t({"", "    "}), i(2),
          t({"", "}"}),
        }),

        s("defer", {
          t("defer "), i(1, "expression"), t(";"),
        }),

        s("errdefer", {
          t("errdefer "), i(1, "expression"), t(";"),
        }),

        s("alloc", {
          t({
            "const allocator = std.heap.page_allocator;",
            ""
          }),
          t("const "), i(1, "variable"),
          t(" = try allocator.alloc("),
          i(2, "u8"),
          t(", "),
          i(3, "size"),
          t(");"),
          t({"", "defer allocator.free("}), i(1), t(");"),
        }),

        s("print", {
          t('std.debug.print("{s}\\n", .{'),
          i(1),
          t('});'),
        }),

        s("dbg", {
          t('std.debug.print("{any}\\n", .{'),
          i(1),
          t('});'),
        }),

      })
    end,
  },
}
