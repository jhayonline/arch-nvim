return {
    "aurum77/live-server.nvim",
    cmd = { "LiveServerStart", "LiveServerStop" },
    keys = {
        { "<leader>ls", "<cmd>LiveServerStart<CR>", desc = "Start Live Server" },
        { "<leader>lq", "<cmd>LiveServerStop<CR>",  desc = "Stop Live Server" },
    },
    config = function()
        require("live-server").setup({
            port = 8080,
            host = "0.0.0.0",
            open_browser = true,
            root_dir = vim.fn.getcwd(),
        })
    end,
}
