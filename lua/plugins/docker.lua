return {
    -- Dockerfile language servers
    {
        "neovim/nvim-lspconfig",
        opts = {
            servers = {
                -- Dockerfile language server
                dockerls = {
                    settings = {
                        docker = {
                            -- Enable diagnostics
                            diagnostics = {
                                enabled = true,
                            },
                            -- Enable hover
                            hover = {
                                enabled = true,
                            },
                            -- Code lens for references
                            codeLens = {
                                enabled = true,
                            },
                        },
                    },
                },
                -- Alternative: docker-compose language support
                docker_compose_language_service = {
                    settings = {
                        dockerCompose = {
                            -- Validate against schema
                            validate = true,
                        },
                    },
                },
            },
        },
    },

    -- Better Dockerfile syntax highlighting
    {
        "nvim-treesitter/nvim-treesitter",
        opts = function(_, opts)
            vim.list_extend(opts.ensure_installed, {
                "dockerfile",
            })
            return opts
        end,
    },

    -- Dockerfile formatting
    {
        "stevearc/conform.nvim",
        opts = {
            formatters_by_ft = {
                dockerfile = { "dockerfile_lint", "prettier" },
            },
            format_on_save = {
                timeout_ms = 500,
                lsp_fallback = true,
            },
        },
    },

    -- Optional: Docker commands and utilities
    {
        "dgrbrady/nvim-docker",
        cmd = { "DockerExec", "DockerComposeUp", "DockerBuild", "DockerRun" },
        keys = {
            { "<leader>db",  "<cmd>DockerBuild<CR>",       desc = "Docker Build" },
            { "<leader>dr",  "<cmd>DockerRun<CR>",         desc = "Docker Run" },
            { "<leader>de",  "<cmd>DockerExec<CR>",        desc = "Docker Exec" },
            { "<leader>dcu", "<cmd>DockerComposeUp<CR>",   desc = "Docker Compose Up" },
            { "<leader>dcd", "<cmd>DockerComposeDown<CR>", desc = "Docker Compose Down" },
            { "<leader>dcl", "<cmd>DockerComposeLogs<CR>", desc = "Docker Compose Logs" },
        },
        config = function()
            require("docker").setup({
                -- Container image to use for running commands
                image = "alpine:latest",
                -- Default shell to use
                shell = "/bin/sh",
                -- Use telescope for selections
                telescope = {
                    enabled = true,
                },
            })
        end,
    },
}
