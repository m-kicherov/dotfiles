return {
  "mfussenegger/nvim-dap",
  dependencies = {
    "rcarriga/nvim-dap-ui",
    "theHamsta/nvim-dap-virtual-text",
    "jay-babu/mason-nvim-dap.nvim",
    "mason-org/mason.nvim",
    "nvim-neotest/nvim-nio",
  },
  config = function()
    local dap = require("dap")
    local dapui = require("dapui")

    -- === UI ===
    dapui.setup()
    require("nvim-dap-virtual-text").setup()

    -- === Авто открытие/закрытие UI ===
    dap.listeners.after.event_initialized["dapui_config"] = function()
      dapui.open()
    end
    dap.listeners.before.event_terminated["dapui_config"] = function()
      dapui.close()
    end
    dap.listeners.before.event_exited["dapui_config"] = function()
      dapui.close()
    end

    -- === Python adapter ===
    dap.adapters.python = {
      type = "executable",
      command = "python3",
      args = { "-m", "debugpy.adapter" },
    }

    dap.configurations.python = {
      {
        type = "python",
        request = "launch",
        name = "Запуск файла",
        program = "${file}",
        pythonPath = function()
          local venv = os.getenv("VIRTUAL_ENV")
          if venv then
            return venv .. "/bin/python"
          else
            return "python3"
          end
        end,
      },
    }

    -- === Яркие брейкпоинты ===
    vim.fn.sign_define("DapBreakpoint", { text = "🟥", texthl = "Error", linehl = "", numhl = "" })
    vim.fn.sign_define("DapBreakpointCondition", { text = "🟧", texthl = "WarningMsg", linehl = "", numhl = "" })
    vim.fn.sign_define("DapBreakpointRejected", { text = "❌", texthl = "ErrorMsg", linehl = "", numhl = "" })
    vim.fn.sign_define("DapStopped", { text = "⭐", texthl = "Title", linehl = "Visual", numhl = "CursorLine" })

    vim.keymap.set("n", "<leader>ddc", dap.continue, { desc = "Debug: Start/Continue" })
    vim.keymap.set("n", "<leader/ddx", dap.terminate, { desc = "Debug: Stop" })
    vim.keymap.set("n", "<leader/ddr", dap.restart, { desc = "Debug: Restart" })

    vim.keymap.set("n", "<leader/ddj", dap.step_over, { desc = "Debug: Step Over" })
    vim.keymap.set("n", "<leader/ddi", dap.step_into, { desc = "Debug: Step Into" })
    vim.keymap.set("n", "<leader/ddk", dap.step_out, { desc = "Debug: Step Out" })

    vim.keymap.set("n", "<leader/ddb", dap.toggle_breakpoint, { desc = "Debug: Toggle Breakpoint" })
    vim.keymap.set("n", "<leader/ddB", function()
      dap.set_breakpoint(vim.fn.input("Breakpoint condition: "))
    end, { desc = "Debug: Conditional Breakpoint" })

    vim.keymap.set("n", "<leader/ddu", dapui.toggle, { desc = "Debug: Toggle UI" })
    vim.keymap.set("n", "<leader/dde", function()
      dapui.eval(nil, { enter = true })
    end, { desc = "Debug: Evaluate Expression" })
  end,
}
