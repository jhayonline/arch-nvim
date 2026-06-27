return {
    -- CSS language servers
    {
        "neovim/nvim-lspconfig",
        opts = {
            servers = {
                -- CSS language server
                cssls = {
                    settings = {
                        css = {
                            validate = true,
                            lint = {
                                compatibleVendorPrefixes = "warning",
                                vendorPrefix = "warning",
                                duplicateProperties = "warning",
                                emptyRules = "warning",
                                importStatement = "warning",
                                boxModel = "warning",
                                universalSelector = "warning",
                                zeroUnits = "warning",
                                fontFaceProperties = "warning",
                                hexColorLength = "warning",
                                argumentsInColorFunction = "warning",
                                unknownProperties = "warning",
                                ieHack = "warning",
                                unknownVendorSpecificProperties = "warning",
                                propertyIgnoredDueToDisplay = "warning",
                                important = "warning",
                                float = "warning",
                                idSelector = "warning",
                            },
                        },
                        scss = {
                            validate = true,
                            lint = {
                                duplicateProperties = "warning",
                                emptyRules = "warning",
                                importStatement = "warning",
                                zeroUnits = "warning",
                                unknownProperties = "warning",
                                ieHack = "warning",
                                important = "warning",
                                float = "warning",
                                idSelector = "warning",
                            },
                        },
                        less = {
                            validate = true,
                            lint = {
                                duplicateProperties = "warning",
                                emptyRules = "warning",
                                importStatement = "warning",
                                zeroUnits = "warning",
                                unknownProperties = "warning",
                                ieHack = "warning",
                                important = "warning",
                                float = "warning",
                                idSelector = "warning",
                            },
                        },
                    },
                },
                -- Tailwind CSS support (if you use Tailwind)
                tailwindcss = {
                    settings = {
                        tailwindCSS = {
                            validate = true,
                            lint = {
                                cssConflict = "warning",
                                invalidApply = "error",
                                invalidConfigPath = "error",
                                invalidScreen = "error",
                                invalidVariant = "error",
                                invalidTailwindDirective = "error",
                                recommendedVariantOrder = "warning",
                            },
                            classAttributes = { "class", "className", "ngClass", "class:list" },
                            includeLanguages = {
                                javascript = "javascript",
                                javascriptreact = "javascriptreact",
                                typescript = "typescript",
                                typescriptreact = "typescriptreact",
                                html = "html",
                                php = "php",
                                elixir = "elixir",
                                eelixir = "eelixir",
                            },
                            editor = {
                                quickSuggestions = true,
                                showPixelValues = true,
                            },
                        },
                    },
                },
            },
        },
    },

    -- Better CSS syntax highlighting
    {
        "nvim-treesitter/nvim-treesitter",
        opts = function(_, opts)
            vim.list_extend(opts.ensure_installed, {
                "css",
                "scss",
                "less",
            })
            return opts
        end,
    },

    -- CSS color highlighting
    {
        "NvChad/nvim-colorizer.lua",
        ft = { "css", "scss", "less", "html", "javascript", "typescript", "javascriptreact", "typescriptreact", "php" },
        config = function()
            require("colorizer").setup({
                filetypes = {
                    "css",
                    "scss",
                    "less",
                    "html",
                    "javascript",
                    "typescript",
                    "javascriptreact",
                    "typescriptreact",
                    "php",
                    "tailwind",
                },
                user_default_options = {
                    RGB = true, -- #RGB hex codes
                    RRGGBB = true, -- #RRGGBB hex codes
                    names = true, -- "Name" codes like Blue or red
                    RRGGBBAA = true, -- #RRGGBBAA hex codes
                    AARRGGBB = true, -- 0xAARRGGBB hex codes
                    rgb_fn = true, -- CSS rgb() and rgba() functions
                    hsl_fn = true, -- CSS hsl() and hsla() functions
                    css = true, -- Enable all CSS features: rgb_fn, hsl_fn, names, RGB, RRGGBB
                    css_fn = true, -- Enable all CSS *functions*: rgb_fn, hsl_fn
                    tailwind = true, -- Enable tailwind colors
                },
            })
        end,
    },

    -- CSS formatting
    {
        "stevearc/conform.nvim",
        opts = {
            formatters_by_ft = {
                css = { "prettier" },
                scss = { "prettier" },
                less = { "prettier" },
            },
            format_on_save = {
                timeout_ms = 500,
                lsp_fallback = true,
            },
        },
    },

    -- Optional: CSS auto-completion for class names
    {
        "hrsh7th/nvim-cmp",
        dependencies = {
            "onsails/lspkind-nvim",
        },
        opts = function(_, opts)
            -- This adds CSS class name completion from your HTML files
            local has_words_before = function()
                local line, col = unpack(vim.api.nvim_win_get_cursor(0))
                return col ~= 0 and
                vim.api.nvim_buf_get_lines(0, line - 1, line, true)[1]:sub(col, col):match("%s") == nil
            end

            -- Extend cmp settings for CSS
            opts.sources = opts.sources or {}
            table.insert(opts.sources, { name = "css", group_index = 2 })
        end,
    },
}
