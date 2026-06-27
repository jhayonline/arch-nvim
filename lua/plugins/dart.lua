return {
    -- Dart language server
    {
        "neovim/nvim-lspconfig",
        opts = {
            servers = {
                dartls = {
                    settings = {
                        dart = {
                            -- Enable completion and snippets
                            completeFunctionCalls = true,
                            showTodos = true,
                            -- Analysis settings
                            analysisExcludedFolders = {
                                vim.fn.expand("$HOME/.pub-cache"),
                                vim.fn.expand("$HOME/.dartServer"),
                            },
                            -- Line length for formatting
                            lineLength = 80,
                            -- Enable flutter support
                            flutterRoot = "/usr/bin/flutter",
                            showGettersAndSetters = true,
                            suggestFromUnimportedLibraries = true,
                        },
                    },
                },
            },
        },
    },

    -- Flutter tools and commands
    {
        "akinsho/flutter-tools.nvim",
        lazy = false,
        dependencies = {
            "nvim-lua/plenary.nvim",
            "stevearc/dressing.nvim", -- Optional for better UI
        },
        ft = { "dart" },
        config = function()
            require("flutter-tools").setup({
                ui = {
                    -- Use telescope or fzf for selections
                    telescope = {
                        enabled = true,
                    },
                },
                decorations = {
                    statusline = {
                        enabled = true,
                        device = true,
                        app_version = true,
                    },
                },
                widget_guides = {
                    enabled = true,
                },
                closing_tags = {
                    prefix = "// ",
                    enabled = true,
                },
                dev_log = {
                    enabled = true,
                    open_cmd = "tabnew", -- Open dev log in new tab
                },
                lsp = {
                    document_color = {
                        enabled = true,
                    },
                },
            })
        end,
    },

    -- Better Dart syntax highlighting
    {
        "nvim-treesitter/nvim-treesitter",
        opts = function(_, opts)
            vim.list_extend(opts.ensure_installed, {
                "dart",
            })
            return opts
        end,
    },

    -- Dart formatting
    {
        "stevearc/conform.nvim",
        opts = {
            formatters_by_ft = {
                dart = { "dart_format" },
            },
            format_on_save = {
                timeout_ms = 500,
                lsp_fallback = true,
            },
        },
    },
}
