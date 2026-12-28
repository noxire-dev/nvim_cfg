return {
  "folke/zen-mode.nvim",
  cmd = "ZenMode",
  keys = {
    { "<leader>tz", "<cmd>ZenMode<CR>", desc = "Zen mode" },
  },
  opts = {
    window = {
      width = 0.72,
      options = { signcolumn = "no", number = false, relativenumber = false },
    },
  },
}
