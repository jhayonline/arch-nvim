return {
    -- Makefile language tools
    {
        "neovim/nvim-lspconfig",
        opts = {
            servers = {
                -- Makefile language server (if available)
                make_ls = {
                    settings = {
                        make = {
                            -- Enable diagnostics
                            diagnostics = {
                                enabled = true,
                            },
                            -- Enable hover
                            hover = {
                                enabled = true,
                            },
                            -- Makefile paths
                            makefilePath = "make",
                            -- Target completion
                            completion = {
                                enabled = true,
                            },
                        },
                    },
                },
            },
        },
    },

    -- Better Makefile syntax highlighting
    {
        "nvim-treesitter/nvim-treesitter",
        opts = function(_, opts)
            vim.list_extend(opts.ensure_installed, {
                "make",
            })
            return opts
        end,
    },

    -- Makefile formatting
    {
        "stevearc/conform.nvim",
        opts = {
            formatters_by_ft = {
                make = { "makefmt" },
            },
            format_on_save = {
                timeout_ms = 500,
                lsp_fallback = true,
            },
        },
    },
}
