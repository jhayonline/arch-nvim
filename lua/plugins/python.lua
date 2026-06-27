return {
    -- Python language server (basedpyright)
    {
        "neovim/nvim-lspconfig",
        opts = {
            servers = {
                basedpyright = {
                    settings = {
                        basedpyright = {
                            analysis = {
                                typeCheckingMode = "basic",
                                diagnosticMode = "workspace",
                                autoImportCompletions = true,
                                enableTypeIgnoreComments = true,
                                followImports = true,
                                reportMissingImports = true,
                                reportMissingTypeStubs = "warning",
                                reportGeneralTypeIssues = "warning",
                                reportOptionalSubscript = "warning",
                                pythonPath = vim.fn.expand("~/.local/share/nvim/mason/bin/python"),
                                venvPath = vim.fn.expand("~/.virtualenvs"),
                                stubPath = vim.fn.expand(
                                    "~/.local/share/nvim/mason/packages/basedpyright/dist/typeshed-fallback/stubs"
                                ),
                                useLibraryCodeForTypes = true,
                            },
                        },
                    },
                },
            },
        },
    },

    {
        "mfussenegger/nvim-dap-python",
        dependencies = {
            "mfussenegger/nvim-dap",
            "rcarriga/nvim-dap-ui",
        },
        ft = { "python" },
        config = function()
            local dap_python = require("dap-python")
            dap_python.setup(vim.fn.stdpath("data") .. "/mason/packages/debugpy/venv/bin/python")

            vim.keymap.set("n", "<F5>", require("dap").continue, { desc = "Continue" })
            vim.keymap.set("n", "<F10>", require("dap").step_over, { desc = "Step Over" })
            vim.keymap.set("n", "<F11>", require("dap").step_into, { desc = "Step Into" })
            vim.keymap.set("n", "<F12>", require("dap").step_out, { desc = "Step Out" })
            vim.keymap.set("n", "<leader>db", require("dap").toggle_breakpoint, { desc = "Toggle Breakpoint" })
            vim.keymap.set("n", "<leader>dr", require("dap").repl.open, { desc = "Open REPL" })
        end,
    },

    {
        "nvim-treesitter/nvim-treesitter",
        opts = function(_, opts)
            vim.list_extend(opts.ensure_installed, { "python" })
            return opts
        end,
    },

    {
        "stevearc/conform.nvim",
        opts = {
            formatters_by_ft = {
                python = { "isort", "black" },
            },
            format_on_save = {
                timeout_ms = 500,
                lsp_fallback = true,
            },
        },
    },

    {
        "linux-cultist/venv-selector.nvim",
        dependencies = {
            "neovim/nvim-lspconfig",
            "nvim-telescope/telescope.nvim",
            "mfussenegger/nvim-dap-python",
        },
        cmd = "VenvSelect",
        keys = {
            { "<leader>vs", "<cmd>VenvSelect<CR>",       desc = "Select Virtual Environment" },
            { "<leader>vc", "<cmd>VenvSelectCached<CR>", desc = "Select Cached Virtual Environment" },
        },
        opts = {
            auto_refresh = true,
            search_patterns = {
                ".venv",
                "venv",
                "virtualenv",
                "env",
                ".virtualenv",
                "virtualenvs",
            },
        },
        config = function(_, opts)
            require("venv-selector").setup(opts)
        end,
    },

    {
        "is0n/jaq-nvim",
        ft = { "python" },
        config = function()
            require("jaq-nvim").setup({
                cmds = {
                    python = "python3",
                },
            })
        end,
    },
}
