return {
  -- HTML language server
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        -- HTML language server
        html = {
          settings = {
            html = {
              format = {
                enable = true,
                wrapLineLength = 120,
                wrapAttributes = "auto", -- auto, force, force-aligned, force-expand-multiline
              },
              suggest = {
                html5 = true,
                angular = false,
                handlebars = false,
                razor = false,
              },
              hover = {
                documentation = true,
                references = true,
              },
            },
          },
        },
        -- CSS language server
        cssls = {
          settings = {
            css = {
              validate = true,
              lint = {
                unknownAtRules = "ignore",
              },
            },
            scss = {
              validate = true,
            },
          },
        },
        -- Emmet support
        emmet_ls = {
          settings = {
            emmet = {
              preferences = {
                -- Add custom preferences here
              },
            },
          },
        },
      },
    },
  },

  -- Better HTML/CSS syntax highlighting
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      vim.list_extend(opts.ensure_installed, {
        "html",
        "css",
        "scss",
      })
      return opts
    end,
  },

  -- Auto-close HTML tags
  {
    "windwp/nvim-ts-autotag",
    ft = { "html", "htmldjango", "javascriptreact", "typescriptreact", "vue", "svelte", "php" },
    config = function()
      require("nvim-ts-autotag").setup()
    end,
  },

  -- HTML formatting
  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = {
        html = { "prettier" },
        css = { "prettier" },
        scss = { "prettier" },
      },
      format_on_save = {
        timeout_ms = 500,
        lsp_fallback = true,
      },
    },
  },
}
