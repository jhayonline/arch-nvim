return {
    -- Assembly language servers
    {
        "neovim/nvim-lspconfig",
        opts = {
            servers = {
                -- ASM Language Server (supports multiple assembly dialects)
                asm_lsp = {
                    settings = {
                        asm = {
                            -- Target architecture (x86, x86_64, arm, aarch64, etc.)
                            target = "x86_64",
                            -- Intel syntax (true) or AT&T syntax (false)
                            intel_syntax = true,
                            -- Enable code lens
                            code_lens = {
                                enable = true,
                            },
                            -- Show documentation
                            documentation = {
                                enable = true,
                            },
                        },
                    },
                },
            },
        },
    },

    -- Better Assembly syntax highlighting
    {
        "nvim-treesitter/nvim-treesitter",
        opts = function(_, opts)
            vim.list_extend(opts.ensure_installed, {
                "asm",
            })
            return opts
        end,
    },

    -- Assembly formatting (using asmfmt for Go assembly, or general formatter)
    {
        "stevearc/conform.nvim",
        opts = {
            formatters_by_ft = {
                asm = { "asmfmt" },
                assembly = { "asmfmt" },
                nasm = { "nasm" },
            },
            format_on_save = {
                timeout_ms = 500,
                lsp_fallback = true,
            },
        },
    },
}
