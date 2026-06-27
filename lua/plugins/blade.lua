return {
    -- Blade language server and tools
    {
        "neovim/nvim-lspconfig",
        opts = {
            servers = {
                -- Blade language server (Laravel blade support)
                blade_ls = {
                    settings = {
                        blade = {
                            -- Enable formatting
                            format = {
                                enable = true,
                            },
                            -- Enable completion
                            completion = {
                                enable = true,
                            },
                            -- Enable diagnostics
                            diagnostics = {
                                enable = true,
                            },
                        },
                    },
                },
            },
        },
    },

    -- Better Blade syntax highlighting
    {
        "nvim-treesitter/nvim-treesitter",
        opts = function(_, opts)
            vim.list_extend(opts.ensure_installed, {
                "blade",
                "php",
                "html",
                "css",
                "javascript",
            })
            return opts
        end,
    },

    -- Blade formatting
    {
        "stevearc/conform.nvim",
        opts = {
            formatters_by_ft = {
                blade = { "blade_formatter" },
                php = { "php_cs_fixer" },
            },
            format_on_save = {
                timeout_ms = 500,
                lsp_fallback = true,
            },
        },
    },
}
