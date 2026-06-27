return {
    -- Bash language servers
    {
        "neovim/nvim-lspconfig",
        opts = {
            servers = {
                -- Bash language server
                bashls = {
                    settings = {
                        bash = {
                            -- Enable shellcheck integration
                            enableShellCheck = true,
                            -- Enable bashate linting
                            enableBashate = true,
                            -- Shell path
                            shellPath = "/bin/bash",
                            -- Shell arguments
                            shellArgs = { "--norc", "--noprofile" },
                            -- Code lens for function references
                            codeLens = {
                                enable = true,
                            },
                            -- Documentation
                            documentation = {
                                enable = true,
                            },
                            -- Explain error messages
                            explain = {
                                enable = true,
                            },
                            -- Global environment variables
                            globals = {
                                "BASH_ENV",
                                "BASH_SOURCE",
                                "BASH_VERSION",
                                "BASH_VERSINFO",
                                "BASH_ALIASES",
                                "BASH_REMATCH",
                                "BASH_ARGV",
                                "BASH_ARGC",
                                "BASH_LINENO",
                                "BASH_SOURCE",
                                "BASH_SUBSHELL",
                                "BASH_EXECUTION_STRING",
                                "BASH_COMMAND",
                                "BASH_ENV",
                                "BASH_XTRACEFD",
                                "CDPATH",
                                "ENV",
                                "FUNCNAME",
                                "GLOBIGNORE",
                                "GROUPS",
                                "HISTFILE",
                                "HISTFILESIZE",
                                "HISTCMD",
                                "HISTCONTROL",
                                "HISTIGNORE",
                                "HISTSIZE",
                                "HOME",
                                "HOSTFILE",
                                "HOSTNAME",
                                "HOSTTYPE",
                                "IGNOREEOF",
                                "INPUTRC",
                                "LANG",
                                "LC_ALL",
                                "LINENO",
                                "MACHTYPE",
                                "MAIL",
                                "MAILCHECK",
                                "MAILPATH",
                                "OLDPWD",
                                "OPTARG",
                                "OPTERR",
                                "OPTIND",
                                "OSTYPE",
                                "PATH",
                                "PIPESTATUS",
                                "POSIXLY_CORRECT",
                                "PPID",
                                "PROMPT_COMMAND",
                                "PROMPT_DIRTRIM",
                                "PS1",
                                "PS2",
                                "PS3",
                                "PS4",
                                "PWD",
                                "RANDOM",
                                "REPLY",
                                "SECONDS",
                                "SHELL",
                                "SHELLOPTS",
                                "SHLVL",
                                "TIMEFORMAT",
                                "TMOUT",
                                "TMPDIR",
                                "UID",
                            },
                            -- Suppress certain diagnostics
                            ignoreShellcheckCodes = {
                                "SC1007",
                                "SC1117",
                                "SC2005",
                                "SC2006",
                            },
                        },
                    },
                },
            },
        },
    },

    -- Better Bash syntax highlighting
    {
        "nvim-treesitter/nvim-treesitter",
        opts = function(_, opts)
            vim.list_extend(opts.ensure_installed, {
                "bash",
            })
            return opts
        end,
    },

    -- Bash formatting
    {
        "stevearc/conform.nvim",
        opts = {
            formatters_by_ft = {
                sh = { "shfmt" },
                bash = { "shfmt" },
                zsh = { "shfmt" },
            },
            format_on_save = {
                timeout_ms = 500,
                lsp_fallback = true,
            },
        },
    },

}
