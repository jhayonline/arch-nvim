return {
  {
    -- "bjarneo/vantablack.nvim",
    "oskarnurm/koda.nvim",
    priority = 1000,
    config = function()
      require("koda").setup({
        transparent = true,
      })
    end,
  },
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "koda",
    },
  },
}
