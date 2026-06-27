return {
    -- Markdown language servers
    {
        "neovim/nvim-lspconfig",
        opts = {
            servers = {
                -- Markdown language server
                marksman = {
                    settings = {
                        marksman = {
                            -- Enable hover preview
                            hover = {
                                enabled = true,
                            },
                            -- Enable completion
                            completion = {
                                enabled = true,
                            },
                            -- Enable diagnostics
                            diagnostics = {
                                enabled = true,
                            },
                        },
                    },
                },
                -- Alternative: markdown-oxide (more features)
                markdown_oxide = {
                    settings = {
                        markdown_oxide = {
                            -- Wiki-style links support
                            wiki_links = true,
                            -- Backlinks
                            backlinks = true,
                        },
                    },
                },
            },
        },
    },

    -- Better Markdown syntax highlighting
    {
        "nvim-treesitter/nvim-treesitter",
        opts = function(_, opts)
            vim.list_extend(opts.ensure_installed, {
                "markdown",
                "markdown_inline",
            })
            return opts
        end,
    },

    -- Live Markdown preview
    {
        "toppair/peek.nvim",
        build = "deno task --quiet build:fast",
        keys = {
            { "<leader>mp", "<cmd>PeekOpen<CR>",  desc = "Open Markdown Preview" },
            { "<leader>mc", "<cmd>PeekClose<CR>", desc = "Close Markdown Preview" },
        },
        opts = {
            theme = "dark",  -- 'dark' or 'light'
            app = "browser", -- 'browser' or 'webview'
        },
        config = function()
            require("peek").setup()
        end,
    },

    -- Markdown formatting
    {
        "stevearc/conform.nvim",
        opts = {
            formatters_by_ft = {
                markdown = { "prettier", "markdownlint" },
                mdx = { "prettier" },
            },
            format_on_save = {
                timeout_ms = 500,
                lsp_fallback = true,
            },
        },
    },

    -- Markdown table formatting
    {
        "kylechui/nvim-surround",
        config = function()
            require("nvim-surround").setup()
        end,
    },

    -- Enhanced markdown utilities
    {
        "iamcco/markdown-preview.nvim",
        cmd = { "MarkdownPreviewToggle", "MarkdownPreview", "MarkdownPreviewStop" },
        keys = {
            { "<leader>mp", "<cmd>MarkdownPreviewToggle<CR>", desc = "Toggle Markdown Preview" },
        },
        build = function()
            vim.fn["mkdp#util#install"]()
        end,
        config = function()
            vim.g.mkdp_auto_start = 0
            vim.g.mkdp_auto_close = 1
            vim.g.mkdp_refresh_slow = 0
            vim.g.mkdp_command_for_global = 0
            vim.g.mkdp_open_to_the_world = 0
            vim.g.mkdp_open_ip = ""
            vim.g.mkdp_echo_preview_url = 0
            vim.g.mkdp_browser = ""
            vim.g.mkdp_filetypes = { "markdown" }
        end,
    },
}
