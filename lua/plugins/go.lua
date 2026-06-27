return {
  -- Go language server
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        gopls = {
          settings = {
            gopls = {
              -- Enable staticcheck for better linting
              analyses = {
                staticcheck = true,
                unusedparams = true,
                shadow = true,
              },
              -- Enable inlay hints
              hints = {
                assignVariableTypes = true,
                compositeLiteralFields = true,
                compositeLiteralTypes = true,
                constantValues = true,
                functionTypeParameters = true,
                parameterNames = true,
                rangeVariableTypes = true,
              },
              -- Use workspace modules
              gofumpt = true, -- Use gofumpt for formatting
              codelenses = {
                gc_details = false,
                generate = true,
                regenerate_cgo = true,
                run_govulncheck = true,
                test = true,
                tidy = true,
                upgrade_dependency = true,
                vendor = true,
              },
              -- Show diagnostics for dependencies
              diagnosticsDelay = "500ms",
              symbolMatcher = "fuzzy",
              -- Experimental features
              experimentalWorkspaceModule = true,
            },
          },
        },
      },
    },
  },

  -- Additional Go tools (testing, coverage, etc.)
  {
    "olexsmir/gopher.nvim",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-telescope/telescope.nvim",
    },
    ft = "go",
    keys = {
      -- Run tests
      { "<leader>gt",  "<cmd>GoTestPkg<CR>",    desc = "Go Test Package" },
      { "<leader>gT",  "<cmd>GoTestFile<CR>",   desc = "Go Test File" },
      { "<leader>gtt", "<cmd>GoTestFunc<CR>",   desc = "Go Test Function" },
      { "<leader>gc",  "<cmd>GoCoverage<CR>",   desc = "Go Coverage" },
      -- Run commands
      { "<leader>gr",  "<cmd>GoRun<CR>",        desc = "Go Run" },
      { "<leader>gb",  "<cmd>GoBuild<CR>",      desc = "Go Build" },
      -- Code generation
      { "<leader>gi",  "<cmd>GoGenerate<CR>",   desc = "Go Generate" },
      { "<leader>ga",  "<cmd>GoAddTag<CR>",     desc = "Add Tags" },
      { "<leader>gr",  "<cmd>GoRmTag<CR>",      desc = "Remove Tags" },
      -- Refactoring
      { "<leader>gi",  "<cmd>GoImpl<CR>",       desc = "Go Implement" },
      { "<leader>gff", "<cmd>GoFillStruct<CR>", desc = "Fill Struct" },
      -- Other
      { "<leader>ge",  "<cmd>GoIfErr<CR>",      desc = "Handle Error" },
    },
    config = function()
      require("gopher").setup({
        commands = {
          go = "go",
          gomodifytags = "gomodifytags",
          gotests = "gotests",
          impl = "impl",
          iferr = "iferr",
        },
      })
    end,
  },

  -- Better Go syntax highlighting
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      vim.list_extend(opts.ensure_installed, {
        "go",
        "gosum",
        "gowork",
      })
      return opts
    end,
  },

  -- Go formatting
  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = {
        go = { "goimports", "gofumpt" },
      },
      format_on_save = {
        timeout_ms = 500,
        lsp_fallback = true,
      },
    },
  },
}
