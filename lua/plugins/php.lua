return {
  -- LSP
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        intelephense = {
          settings = {
            intelephense = {
              files = {
                maxSize = 5000000,
                associations = { "*.php", "*.phtml" },
              },
              completion = {
                triggerParameterHints = true,
                fullyQualifyGlobalConstantsAndFunctions = true,
              },
              -- Uncomment and add your licence key if you have one:
              -- licenceKey = vim.fn.expand("~/.config/intelephense/licence.txt"),
            },
          },
        },
      },
      -- Do NOT add a setup.intelephense function here;
      -- let LazyVim wire up blink.cmp capabilities automatically.
    },
  },

  -- Formatting
  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = {
        php = { "php_cs_fixer" },
      },
      format_on_save = {
        timeout_ms = 500,
        lsp_format = "fallback", -- replaces deprecated lsp_fallback
      },
    },
  },

  -- Laravel helpers
  {
    "adalessa/laravel.nvim",
    dependencies = {
      "nvim-telescope/telescope.nvim",
      "nvim-lua/plenary.nvim",
    },
    ft = "php",
    cmd = { "Sail", "Artisan", "Laravel" },
    keys = {
      { "<leader>la", "<cmd>Laravel artisan<CR>", desc = "Laravel Artisan" },
      { "<leader>lr", "<cmd>Laravel routes<CR>",  desc = "Laravel Routes" },
      { "<leader>lm", "<cmd>Laravel related<CR>", desc = "Laravel Related Files" },
      { "<leader>lt", "<cmd>Laravel tinker<CR>",  desc = "Laravel Tinker" },
      { "<leader>ll", "<cmd>Laravel logs<CR>",    desc = "Laravel Logs" },
    },
    config = function()
      require("laravel").setup({
        lsp_server = "intelephense",
      })
    end,
  },
}
