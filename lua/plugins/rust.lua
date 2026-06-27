return {
  -- Rust language server
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        rust_analyzer = {
          settings = {
            ["rust-analyzer"] = {
              -- Enable cargo check on save
              checkOnSave = {
                command = "clippy", -- Use clippy for better warnings
              },
              -- Inlay hints for types and parameters
              inlayHints = {
                typeHints = true,
                parameterHints = true,
                chainingHints = true,
              },
            },
          },
        },
      },
    },
  },

  -- Rust tools (crates, expand, etc.)
  {
    "mrcjkb/rustaceanvim",
    version = "^5",
    ft = { "rust" },
    config = function()
      vim.g.rustaceanvim = {
        tools = {
          float_win_config = {
            border = "rounded",
          },
        },
        server = {
          on_attach = function(client, bufnr)
            -- Keymaps specific to Rust
            vim.keymap.set("n", "K", function()
              vim.cmd.RustLsp({ "hover", "actions" })
            end, { buffer = bufnr, desc = "Rust Hover Actions" })
          end,
          default_settings = {
            ["rust-analyzer"] = {
              cargo = {
                allFeatures = true,
              },
            },
          },
        },
      }
    end,
  },

  -- Better Rust syntax highlighting
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      vim.list_extend(opts.ensure_installed, {
        "rust",
        "toml", -- For Cargo.toml files
      })
      return opts
    end,
  },

  -- Cargo integration
  {
    "saecki/crates.nvim",
    ft = { "toml" },
    config = function()
      require("crates").setup({
        completion = {
          crates = {
            enabled = true,
          },
        },
      })
    end,
  },
}
