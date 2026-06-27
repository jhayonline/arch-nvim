return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        omnisharp = {
          settings = {
            FormattingOptions = {
              EnableEditorConfigSupport = true,
              OrganizeImports = true,
              NewLine = "\n",
              UseTabs = false,
              TabSize = 2,
              IndentationSize = 2,
            },
            RoslynExtensionsOptions = {
              EnableAnalyzersSupport = true,
              EnableDecompilationSupport = true,
              LocationPaths = {},
            },
            Sdk = {
              IncludePrereleases = true,
            },
            MsBuild = {
              Enable = true,
              LoadProjectsOnDemand = true,
              -- Remove UseLegacySdkResolver unless you specifically need it;
              -- it causes issues with modern .NET SDK projects
            },
            Completion = {
              ShowCompletionItemsFromUnimportedNamespaces = true,
              TriggerCompletionForEnumLiteral = true,
              TriggerCompletionForConstructor = true,
            },
          },
          cmd = { "OmniSharp" },
        },
      },
    },
  },

  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      vim.list_extend(opts.ensure_installed, { "c_sharp" })
      return opts
    end,
  },

  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = {
        -- csharpier is the correct formatter name in conform
        -- install with: dotnet tool install -g csharpier
        cs = { "csharpier" },
      },
      formatters = {
        csharpier = {
          command = "dotnet-csharpier",
          args = { "--write-stdout" },
          stdin = true,
        },
      },
      format_on_save = {
        timeout_ms = 3000, -- csharpier can be slow on first run
        lsp_format = "never", -- disable OmniSharp LSP formatting entirely
      },
    },
  },

  {
    "mfussenegger/nvim-dap",
    dependencies = {
      "rcarriga/nvim-dap-ui",
      "nvim-neotest/nvim-nio",
    },
    config = function()
      local dap = require("dap")
      local dapui = require("dapui") -- was "dap-ui", which is wrong

      dap.adapters.netcoredbg = {
        type = "executable",
        command = vim.fn.stdpath("data") .. "/mason/bin/netcoredbg",
        args = { "--interpreter=vscode" },
      }

      dap.configurations.cs = {
        {
          type = "netcoredbg",
          name = "Launch",
          request = "launch",
          program = function()
            return vim.fn.input("Path to dll: ", vim.fn.getcwd() .. "/bin/Debug/", "file")
          end,
          args = function()
            return vim.split(vim.fn.input("Arguments: "), " ")
          end,
          cwd = "${workspaceFolder}",
        },
        {
          type = "netcoredbg",
          name = "Attach",
          request = "attach",
          processId = require("dap.utils").pick_process,
        },
      }

      vim.keymap.set("n", "<F5>",        dap.continue,          { desc = "Continue" })
      vim.keymap.set("n", "<F10>",       dap.step_over,         { desc = "Step Over" })
      vim.keymap.set("n", "<F11>",       dap.step_into,         { desc = "Step Into" })
      vim.keymap.set("n", "<F12>",       dap.step_out,          { desc = "Step Out" })
      vim.keymap.set("n", "<leader>db",  dap.toggle_breakpoint, { desc = "Toggle Breakpoint" })
      vim.keymap.set("n", "<leader>dr",  dap.repl.open,         { desc = "Open REPL" })

      dapui.setup()
      dap.listeners.after.event_initialized["dapui_config"]  = dapui.open
      dap.listeners.before.event_terminated["dapui_config"]  = dapui.close
      dap.listeners.before.event_exited["dapui_config"]      = dapui.close
    end,
    ft = { "cs" },
  },

  {
    "Issafalcon/neotest-dotnet",
    dependencies = { "nvim-neotest/neotest" },
    ft = { "cs" },
    config = function()
      require("neotest").setup({
        adapters = {
          require("neotest-dotnet")(),
        },
      })
    end,
  },
}
