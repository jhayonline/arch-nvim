return {
  -- Zig language server (ZLS)
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        zls = {
          settings = {
            zls = {
              -- Enable build on save
              enable_build_on_save = true,
              -- Enable semantic highlighting
              enable_semantic_tokens = true,
              -- Enable snippets
              enable_snippets = true,
              -- Enable autofix
              enable_autofix = true,
              -- Warn about style issues
              warn_style = true,
              -- Skip stdlib references
              skip_std_references = false,
              -- Path to Zig executable
              zig_exe_path = "zig",
              -- Path to ZLS executable
              zls_exe_path = vim.fn.stdpath("data") .. "/mason/bin/zls",
            },
          },
        },
      },
    },
  },

  -- Better Zig syntax highlighting
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      vim.list_extend(opts.ensure_installed, {
        "zig",
      })
      return opts
    end,
  },

  -- Zig formatting
  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = {
        zig = { "zigfmt" },
      },
      format_on_save = {
        timeout_ms = 500,
        lsp_fallback = true,
      },
    },
  },

  -- Optional: Zig debugging support
  {
    "mfussenegger/nvim-dap",
    dependencies = {
      "rcarriga/nvim-dap-ui",
      "nvim-neotest/nvim-nio",
    },
    config = function()
      local dap = require("dap")
      local dapui = require("dapui")

      -- Setup Zig debugging (using codelldb)
      dap.adapters.codelldb = {
        type = "server",
        port = "${port}",
        executable = {
          command = vim.fn.stdpath("data") .. "/mason/bin/codelldb",
          args = { "--port", "${port}" },
        },
      }

      dap.configurations.zig = {
        {
          name = "Launch",
          type = "codelldb",
          request = "launch",
          program = function()
            -- Try to find the executable in zig-out/bin/
            local cwd = vim.fn.getcwd()
            local zig_out = cwd .. "/zig-out/bin/"
            local executable = vim.fn.input("Path to executable: ", zig_out, "file")
            return executable
          end,
          cwd = "${workspaceFolder}",
          stopOnEntry = false,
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
      vim.keymap.set("n", "<leader>dr", dap.repl.open, { desc = "Open REPL" })

      dapui.setup()
      dap.listeners.after.event_initialized["dapui_config"] = dapui.open
      dap.listeners.before.event_terminated["dapui_config"] = dapui.close
      dap.listeners.before.event_exited["dapui_config"] = dapui.close
    end,
    ft = { "zig" },
  },
}
