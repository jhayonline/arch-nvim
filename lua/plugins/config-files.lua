return {
    -- JSON, YAML, TOML language servers
    {
        "neovim/nvim-lspconfig",
        opts = {
            servers = {
                -- JSON language server
                jsonls = {
                    settings = {
                        json = {
                            -- Formatting options
                            format = {
                                enable = true,
                                indent = {
                                    spaces = 2,
                                },
                            },
                            -- Schema validation
                            schemas = {
                                {
                                    fileMatch = { "package.json" },
                                    url = "https://json.schemastore.org/package.json",
                                },
                                {
                                    fileMatch = { "tsconfig*.json" },
                                    url = "https://json.schemastore.org/tsconfig.json",
                                },
                                {
                                    fileMatch = { ".prettierrc", ".prettierrc.json" },
                                    url = "https://json.schemastore.org/prettierrc.json",
                                },
                                {
                                    fileMatch = { ".eslintrc", ".eslintrc.json" },
                                    url = "https://json.schemastore.org/eslintrc.json",
                                },
                                {
                                    fileMatch = { "composer.json" },
                                    url = "https://getcomposer.org/schema.json",
                                },
                                {
                                    fileMatch = { "manifest.json" },
                                    url = "https://json.schemastore.org/chrome-manifest.json",
                                },
                            },
                            -- Validation options
                            validate = {
                                enable = true,
                            },
                        },
                    },
                },

                -- YAML language server
                yamlls = {
                    settings = {
                        yaml = {
                            -- Formatting options
                            format = {
                                enable = true,
                                bracketSpacing = true,
                                printWidth = 120,
                                proseWrap = "preserve",
                            },
                            -- Schema validation
                            schemas = {
                                {
                                    fileMatch = { ".github/workflows/*.yml", ".github/workflows/*.yaml" },
                                    url = "https://json.schemastore.org/github-workflow.json",
                                },
                                {
                                    fileMatch = { ".gitlab-ci.yml" },
                                    url =
                                    "https://gitlab.com/gitlab-org/gitlab/-/raw/master/app/assets/javascripts/editor/schema/ci.json",
                                },
                                {
                                    fileMatch = { "docker-compose*.yml", "docker-compose*.yaml" },
                                    url = "https://json.schemastore.org/docker-compose.json",
                                },
                                {
                                    fileMatch = { "k8s/*.yml", "k8s/*.yaml" },
                                    url =
                                    "https://raw.githubusercontent.com/yannh/kubernetes-json-schema/master/v1.24.0-standalone-strict/all.json",
                                },
                                {
                                    fileMatch = { "ansible/*.yml", "ansible/*.yaml" },
                                    url = "https://json.schemastore.org/ansible-playbook.json",
                                },
                            },
                            -- Completion options
                            completion = true,
                            -- Hover options
                            hover = true,
                            -- Validate options
                            validate = true,
                            -- Custom tags
                            customTags = {
                                "!reference sequence",
                                "!reset sequence",
                                "!expand sequence",
                                "!include sequence",
                                "!override sequence",
                                "!import sequence",
                            },
                        },
                    },
                },

                -- TOML language server
                taplo = {
                    settings = {
                        taplo = {
                            -- Formatting options
                            format = {
                                enabled = true,
                                indentType = "Spaces",
                                indentWidth = 2,
                                reorderKeys = true,
                                reorderArrays = true,
                                columnWidth = 80,
                                compactArrays = false,
                                inlineTables = false,
                                alignEntries = true,
                                alignComments = true,
                            },
                            -- Completion options
                            completion = {
                                enabled = true,
                            },
                            -- Lint options
                            lint = {
                                enabled = true,
                            },
                        },
                    },
                },
            },
        },
    },

    -- Better syntax highlighting for config files
    {
        "nvim-treesitter/nvim-treesitter",
        opts = function(_, opts)
            vim.list_extend(opts.ensure_installed, {
                "json",
                "json5",
                "jsonc",
                "yaml",
                "toml",
            })
            return opts
        end,
    },

    -- Formatting for config files
    {
        "stevearc/conform.nvim",
        opts = {
            formatters_by_ft = {
                json = { "prettier", "jq" },
                jsonc = { "prettier" },
                yaml = { "prettier", "yamlfix" },
                yml = { "prettier", "yamlfix" },
                toml = { "taplo" },
            },
            format_on_save = {
                timeout_ms = 500,
                lsp_fallback = true,
            },
        },
    },

    -- Optional: JSON path navigation
    {
        "tpope/vim-jdaddy",
        cmd = { "Jq" },
        keys = {
            { "<leader>jq", "<cmd>Jq<CR>", desc = "Query JSON with jq" },
        },
    },
}
