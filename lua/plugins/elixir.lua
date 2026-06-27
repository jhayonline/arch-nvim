return {
    -- Elixir language server (ElixirLS)
    {
        "neovim/nvim-lspconfig",
        opts = {
            servers = {
                elixirls = {
                    -- ElixirLS settings
                    settings = {
                        elixirLS = {
                            -- Dialyzer integration
                            dialyzerEnabled = true,
                            dialyzerFormat = "dialyzer",
                            -- Enable fetch dependencies
                            fetchDeps = true,
                            -- Enable signature help
                            signatureAfterComplete = true,
                            -- Enable suggest specs
                            suggestSpecs = true,
                            -- Enable auto build
                            autoBuild = true,
                            -- Enable mix format
                            mixFormat = true,
                            -- Enable path formatting
                            formatPath = true,
                            -- Enable debugger
                            enableDebug = true,
                            -- Trace server
                            trace = {
                                server = false,
                            },
                        },
                    },
                },
            },
        },
    },

    -- Better Elixir syntax highlighting
    {
        "nvim-treesitter/nvim-treesitter",
        opts = function(_, opts)
            vim.list_extend(opts.ensure_installed, {
                "elixir",
                "eex",
                "heex",
            })
            return opts
        end,
    },

    -- Elixir formatting
    {
        "stevearc/conform.nvim",
        opts = {
            formatters_by_ft = {
                elixir = { "mix_format" },
                eelixir = { "mix_format" },
                heex = { "mix_format" },
            },
            format_on_save = {
                timeout_ms = 500,
                lsp_fallback = true,
            },
        },
    },

    -- Optional: Better Elixir utilities
    {
        "mhanberg/elixir.nvim",
        dependencies = {
            "nvim-lua/plenary.nvim",
            "neovim/nvim-lspconfig",
        },
        ft = { "elixir", "eex", "heex" },
        config = function()
            require("elixir").setup({
                -- Enable hex package suggestions
                hex_suggest = true,
                -- Enable ecto support
                ecto_support = true,
                -- Enable phoenix support
                phoenix_support = true,
            })
        end,
    },
}
