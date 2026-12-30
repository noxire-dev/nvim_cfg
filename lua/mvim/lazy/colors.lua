-- Active theme: midnight-moon (colors/midnight-moon.lua, built on kanagawa).
-- Switch with <leader>tc or :colorscheme rose-pine / tokyonight / kanagawa.
return {
  {
    "rebelot/kanagawa.nvim",
    priority = 1000,
    lazy = false,
    config = function()
      vim.cmd.colorscheme("midnight-moon")
    end,
  },
  {
    "rose-pine/neovim",
    name = "rose-pine",
    lazy = true,
    opts = { disable_background = false, styles = { italic = false } },
  },
  {
    "folke/tokyonight.nvim",
    lazy = true,
    opts = { style = "moon" },
  },
}
