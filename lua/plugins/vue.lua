return {
    -- Vue language server
    {
        "neovim/nvim-lspconfig",
        opts = {
            servers = {
                -- Volar (Vue Language Server) - official Vue LSP
                volar = {
                    init_options = {
                        vue = {
                            -- Hybrid mode for TS/JS
                            hybridMode = true,
                        },
                        typescript = {
                            tsdk = vim.fn.stdpath("data") ..
                            "/mason/packages/typescript-language-server/node_modules/typescript/lib",
                        },
                    },
                    settings = {
                        vetur = {
                            completion = {
                                autoImport = true,
                                tagCasing = "kebab",
                                useScaffoldSnippets = true,
                            },
                            format = {
                                enable = true,
                                options = {
                                    tabSize = 2,
                                    useTabs = false,
                                },
                            },
                            validation = {
                                script = true,
                                style = true,
                                template = true,
                            },
                        },
                        typescript = {
                            inlayHints = {
                                includeInlayParameterNameHints = "all",
                                includeInlayParameterNameHintsWhenArgumentMatchesName = true,
                                includeInlayFunctionParameterTypeHints = true,
                                includeInlayVariableTypeHints = true,
                                includeInlayPropertyDeclarationTypeHints = true,
                            },
                        },
                        javascript = {
                            inlayHints = {
                                includeInlayParameterNameHints = "all",
                                includeInlayParameterNameHintsWhenArgumentMatchesName = true,
                                includeInlayFunctionParameterTypeHints = true,
                                includeInlayVariableTypeHints = true,
                            },
                        },
                    },
                },
                -- Also support Vetur (for Vue 2 projects)
                vetur = {
                    settings = {
                        vetur = {
                            completion = {
                                autoImport = true,
                                tagCasing = "kebab",
                                useScaffoldSnippets = true,
                            },
                            format = {
                                enable = true,
                                options = {
                                    tabSize = 2,
                                    useTabs = false,
                                },
                            },
                            validation = {
                                script = true,
                                style = true,
                                template = true,
                            },
                        },
                    },
                },
            },
        },
    },

    -- Better Vue syntax highlighting
    {
        "nvim-treesitter/nvim-treesitter",
        opts = function(_, opts)
            vim.list_extend(opts.ensure_installed, {
                "vue",
            })
            return opts
        end,
    },

    -- Vue formatting
    {
        "stevearc/conform.nvim",
        opts = {
            formatters_by_ft = {
                vue = { "prettier" },
            },
            format_on_save = {
                timeout_ms = 500,
                lsp_fallback = true,
            },
        },
    },

    -- Auto-closing Vue tags
    {
        "windwp/nvim-ts-autotag",
        ft = { "vue", "html" },
        config = function()
            require("nvim-ts-autotag").setup()
        end,
    },
}
