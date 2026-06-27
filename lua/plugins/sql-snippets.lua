return {
    {
        "L3MON4D3/LuaSnip",
        config = function()
            local ls = require("luasnip")
            local s = ls.snippet
            local t = ls.text_node
            local i = ls.insert_node

            -- SQL snippets
            ls.add_snippets("sql", {

                s("select", {
                    t("SELECT "), i(1, "*"),
                    t({ "", "FROM " }), i(2, "table_name"),
                    t({ "", "WHERE " }), i(3, "condition"), t(";"),
                }),

                s("select_all", {
                    t("SELECT * FROM "), i(1, "table_name"), t(";"),
                }),

                s("insert", {
                    t("INSERT INTO "), i(1, "table_name"),
                    t(" ("), i(2, "columns"), t(")"),
                    t({ "", "VALUES (" }), i(3, "values"), t(");"),
                }),

                s("update", {
                    t("UPDATE "), i(1, "table_name"),
                    t({ "", "SET " }), i(2, "column = value"),
                    t({ "", "WHERE " }), i(3, "condition"), t(";"),
                }),

                s("delete", {
                    t("DELETE FROM "), i(1, "table_name"),
                    t({ "", "WHERE " }), i(2, "condition"), t(";"),
                }),

                s("create_table", {
                    t("CREATE TABLE "), i(1, "table_name"), t(" ("),
                    t({ "", "    " }), i(2, "id SERIAL PRIMARY KEY,"),
                    t({ "", "    " }), i(3, "created_at TIMESTAMP DEFAULT NOW()"),
                    t({ "", ");" }),
                }),

                -- JOIN (FIXED)
                s("join", {
                    t("SELECT "), i(1, "columns"),
                    t({ "", "FROM " }), i(2, "table1"),
                    t({ "", "JOIN " }), i(3, "table2"),
                    t(" ON "), i(4, "table1.id = table2.foreign_id"),
                    t(";"),
                }),

                s("left_join", {
                    t("SELECT "), i(1, "columns"),
                    t({ "", "FROM " }), i(2, "table1"),
                    t({ "", "LEFT JOIN " }), i(3, "table2"),
                    t(" ON "), i(4, "table1.id = table2.foreign_id"),
                    t(";"),
                }),

                s("group_by", {
                    t("SELECT "), i(1, "column"), t(", COUNT(*)"),
                    t({ "", "FROM " }), i(2, "table_name"),
                    t({ "", "GROUP BY " }), i(3, "column"),
                    t(";"),
                }),

                s("order_by", {
                    t("ORDER BY "), i(1, "column"),
                    t(" "), i(2, "ASC"), t(";"),
                }),

                s("limit", {
                    t("LIMIT "), i(1, "10"),
                    t(" OFFSET "), i(2, "0"), t(";"),
                }),

                s("index", {
                    t("CREATE INDEX idx_"), i(1, "name"),
                    t(" ON "), i(2, "table_name"),
                    t(" ("), i(3, "column"), t(");"),
                }),

                s("view", {
                    t("CREATE VIEW "), i(1, "view_name"), t(" AS"),
                    t({ "", "SELECT " }), i(2, "*"),
                    t({ "", "FROM " }), i(3, "table_name"),
                    t({ "", "WHERE " }), i(4, "condition"), t(";"),
                }),

                -- PostgreSQL
                s("psql_conn", {
                    t("psql -h "), i(1, "localhost"),
                    t(" -U "), i(2, "username"),
                    t(" -d "), i(3, "database"),
                    t(" -p "), i(4, "5432"),
                }),

                -- MySQL
                s("mysql_conn", {
                    t("mysql -h "), i(1, "localhost"),
                    t(" -u "), i(2, "username"),
                    t(" -p -D "), i(3, "database"),
                }),

            })
        end,
    },
}
