return {
  {
    "rose-pine/neovim",
    name = "rose-pine",
    priority = 1000,
    lazy = false,
    config = function()
      require("rose-pine").setup({
        disable_background = false,
        styles = { italic = false },
      })
      vim.cmd.colorscheme("rose-pine")
    end,
  },
  {
    "folke/tokyonight.nvim",
    priority = 1000,
    lazy = false,
    opts = { style = "moon" },
  },
  {
    "rebelot/kanagawa.nvim",
    priority = 1000,
    lazy = false,
  },
}
