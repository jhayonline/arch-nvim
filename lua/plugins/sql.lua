return {
    -- SQL language servers
    {
        "neovim/nvim-lspconfig",
        opts = {
            servers = {
                -- SQL language server (supports multiple dialects)
                sqlls = {
                    settings = {
                        sql = {
                            -- Default dialect (postgres, mysql, sqlite, etc.)
                            defaultDialect = "postgres",
                            -- Enable formatting
                            format = {
                                enable = true,
                                uppercaseKeywords = true, -- Convert keywords to uppercase
                                linesBetweenQueries = 1,
                            },
                            -- Auto-completion
                            autoComplete = {
                                enabled = true,
                                fromAllSchemas = true,
                            },
                            -- Execution
                            execute = {
                                openOutputInNewTab = true,
                            },
                        },
                    },
                },
                -- Alternative: PostgreSQL specific
                postgres_lsp = {
                    settings = {
                        postgres = {
                            connections = {
                                {
                                    host = "localhost",
                                    port = 5432,
                                    user = "postgres",
                                    database = "postgres",
                                },
                            },
                        },
                    },
                },
                -- Alternative: SQLite specific
                sqls = {
                    settings = {
                        sqls = {
                            connections = {
                                {
                                    driver = "sqlite3",
                                    dataSourceName = vim.fn.expand("~/test.db"),
                                },
                            },
                        },
                    },
                },
            },
        },
    },

    -- Better SQL syntax highlighting
    {
        "nvim-treesitter/nvim-treesitter",
        opts = function(_, opts)
            vim.list_extend(opts.ensure_installed, {
                "sql",
            })
            return opts
        end,
    },

    -- SQL formatting
    {
        "stevearc/conform.nvim",
        opts = {
            formatters_by_ft = {
                sql = { "sqlfluff" }, -- Also available: "pg_format", "sqlformat"
            },
            format_on_save = {
                timeout_ms = 500,
                lsp_fallback = true,
            },
        },
    },

    -- Optional: Database explorer
    {
        "kristijanhusak/vim-dadbod",
        dependencies = {
            "kristijanhusak/vim-dadbod-ui",
            "kristijanhusak/vim-dadbod-completion",
        },
        cmd = { "DB", "DBUI", "DBUIToggle" },
        keys = {
            { "<leader>db", "<cmd>DBUIToggle<CR>",           desc = "Toggle Database UI" },
            { "<leader>dq", "<cmd>DBUIAddQuery<CR>",         desc = "Add Query" },
            { "<leader>dr", "<cmd>DBUIRenameConnection<CR>", desc = "Rename Connection" },
        },
        config = function()
            -- Dadbod configuration
            vim.g.db_ui_show_help = 0
            vim.g.db_ui_use_nerd_fonts = 1
            vim.g.db_ui_auto_execute_table_helpers = 1
            vim.g.db_ui_execute_on_save = 0

            -- Dadbod completion
            vim.cmd([[
        let g:db_ui_use_omnifunc = 1
      ]])
        end,
    },
}
