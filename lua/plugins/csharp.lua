return {
  -- C# language server (OmniSharp)
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        omnisharp = {
          -- OmniSharp settings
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
              UseLegacySdkResolver = true,
              LoadProjectsOnDemand = true,
            },
            Completion = {
              ShowCompletionItemsFromUnimportedNamespaces = true,
              TriggerCompletionForEnumLiteral = true,
              TriggerCompletionForConstructor = true,
            },
            DiagnosticOptions = {
              BlockTestOutput = false,
              BlockConsoleOutput = false,
            },
          },
          -- OmniSharp command
          cmd = { "OmniSharp" },
        },
      },
    },
  },

  -- Better C# syntax highlighting
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      vim.list_extend(opts.ensure_installed, {
        "c_sharp",
      })
      return opts
    end,
  },

  -- C# formatting
  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = {
        cs = { "omnisharp" }, -- Modern C# formatter, or use "omnisharp"
      },
      format_on_save = {
        timeout_ms = 500,
        lsp_fallback = true,
      },
    },
  },

  -- Optional: C# debugging support
  {
    "mfussenegger/nvim-dap",
    dependencies = {
      "rcarriga/nvim-dap-ui",
      "nvim-neotest/nvim-nio",
      "suketa/nvim-dap-ruby", -- just for reference
    },
    config = function()
      local dap = require("dap")
      local dapui = require("dap-ui")

      -- Setup C# debugging with netcoredbg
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
            local args = vim.fn.input("Arguments: ")
            return vim.split(args, " ")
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

      -- Keymaps for debugging
      vim.keymap.set("n", "<F5>", dap.continue, { desc = "Continue" })
      vim.keymap.set("n", "<F10>", dap.step_over, { desc = "Step Over" })
      vim.keymap.set("n", "<F11>", dap.step_into, { desc = "Step Into" })
      vim.keymap.set("n", "<F12>", dap.step_out, { desc = "Step Out" })
      vim.keymap.set("n", "<leader>db", dap.toggle_breakpoint, { desc = "Toggle Breakpoint" })
      vim.keymap.set("n", "<leader>dr", dap.repl.open, { desc = "Open REPL" })

      dapui.setup()
      dap.listeners.after.event_initialized["dapui_config"] = dapui.open
      dap.listeners.before.event_terminated["dapui_config"] = dapui.close
      dap.listeners.before.event_exited["dapui_config"] = dapui.close
    end,
    ft = { "cs" },
  },

  -- Optional: C# test runner
  {
    "Issafalcon/neotest-dotnet",
    dependencies = {
      "nvim-neotest/neotest",
    },
    ft = { "cs" },
    config = function()
      require("neotest").setup({
        adapters = {
          require("neotest-dotnet")({
            dll_path = function(spec)
              return spec:get_build_path() .. "/" .. spec:get_project_name() .. ".dll"
            end,
          }),
        },
      })
    end,
  },
}
