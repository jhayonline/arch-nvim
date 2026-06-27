return {
  -- Java language server (JDTLS)
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        jdtls = {
          -- JDTLS specific settings
          settings = {
            java = {
              -- Enable Eclipse formatter
              eclipse = {
                downloadSources = true,
              },
              -- Maven/Gradle integration
              maven = {
                downloadSources = true,
              },
              -- Code completion
              completion = {
                favoriteStaticMembers = {
                  "org.junit.jupiter.api.Assertions.*",
                  "org.junit.Assert.*",
                  "org.mockito.Mockito.*",
                },
              },
              -- Content assist
              contentProvider = {
                prefer = "fernflower",
              },
              -- Formatting
              format = {
                enabled = true,
                settings = {
                  url = vim.fn.expand("~/.config/eclipse-java-formatter.xml"),
                  profile = "Eclipse",
                },
              },
              -- Configuration
              configuration = {
                updateBuildConfiguration = "interactive",
                checkProjectSettingsExclusions = false,
              },
              -- Errors/Warnings
              errors = {
                incompleteClasspath = {
                  severity = "warning",
                },
              },
              -- Import management
              imports = {
                gradle = {
                  enabled = true,
                  wrapperEnabled = true,
                },
                maven = {
                  enabled = true,
                },
              },
              -- References
              references = {
                includeAccessors = true,
                includeDecompiledSources = true,
              },
              -- Type hierarchy
              typeHierarchy = {
                lazyResolve = false,
              },
              -- Progress reporting
              progressReports = {
                enabled = true,
              },
              -- Signature help
              signatureHelp = {
                enabled = true,
              },
              -- Source attachments
              sources = {
                download = true,
              },
              -- Templates
              templates = {
                fileHeader = {
                  enabled = false,
                },
                typeComment = {
                  enabled = false,
                },
              },
            },
          },
          -- Additional init options
          init_options = {
            extendedClientCapabilities = {
              progressReportProvider = true,
              classFileContentsSupport = true,
              overrideMethodsPromptSupport = true,
              hashCodeEqualsPromptSupport = true,
            },
          },
          -- JDTLS command
          cmd = {
            "jdtls",
          },
        },
      },
    },
  },

  -- Better Java syntax highlighting
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      vim.list_extend(opts.ensure_installed, {
        "java",
        "properties",
      })
      return opts
    end,
  },

  -- Java formatting
  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = {
        java = { "google-java-format" },
      },
      format_on_save = {
        timeout_ms = 500,
        lsp_fallback = true,
      },
    },
  },

  -- Optional: Java debugging support
  {
    "mfussenegger/nvim-dap",
    dependencies = {
      "rcarriga/nvim-dap-ui",
      "nvim-neotest/nvim-nio",
    },
    config = function()
      local dap = require("dap")
      local dapui = require("dapui")

      -- Setup Java debugging with java-debug-adapter
      dap.adapters.java = {
        type = "executable",
        command = "java-debug-adapter",
        args = {},
      }

      dap.configurations.java = {
        {
          type = "java",
          request = "attach",
          name = "Debug (Attach)",
          hostName = "localhost",
          port = 5005,
        },
        {
          type = "java",
          request = "launch",
          name = "Debug (Launch)",
          mainClass = function()
            local class = vim.fn.input("Main class: ")
            return class
          end,
          projectName = function()
            local project = vim.fn.input("Project name: ")
            return project
          end,
          args = function()
            local args = vim.fn.input("Arguments: ")
            return vim.split(args, " ")
          end,
        },
      }

      -- Keymaps for debugging
      vim.keymap.set("n", "<F5>", dap.continue, { desc = "Continue" })
      vim.keymap.set("n", "<F10>", dap.step_over, { desc = "Step Over" })
      vim.keymap.set("n", "<F11>", dap.step_into, { desc = "Step Into" })
      vim.keymap.set("n", "<F12>", dap.step_out, { desc = "Step Out" })
      vim.keymap.set("n", "<leader>db", dap.toggle_breakpoint, { desc = "Toggle Breakpoint" })

      dapui.setup()
      dap.listeners.after.event_initialized["dapui_config"] = dapui.open
      dap.listeners.before.event_terminated["dapui_config"] = dapui.close
      dap.listeners.before.event_exited["dapui_config"] = dapui.close
    end,
    ft = { "java" },
  },
}
