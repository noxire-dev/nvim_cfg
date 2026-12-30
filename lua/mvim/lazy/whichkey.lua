return {
  "folke/which-key.nvim",
  event = "VeryLazy",
  opts = {
    preset = "helix",
    delay = 0,
    spec = {
      { "<leader>b", group = "buffer" },
      { "<leader>c", group = "claude", mode = { "n", "x" } },
      { "<leader>g", group = "git" },
      { "<leader>h", group = "harpoon" },
      { "<leader>l", group = "lsp / language", mode = { "n", "x" } },
      { "<leader>n", group = "new scratch" },
      { "<leader>s", group = "search" },
      { "<leader>t", group = "toggle" },
      { "<leader>x", group = "problems" },
      { "gr", group = "lsp" },
      { "gs", group = "surround" },
      { "g",         group = "goto" },
      { "[",         group = "prev" },
      { "]",         group = "next" },
    },
  },
  keys = {
    {
      "<leader>?",
      function() require("which-key").show({ global = false }) end,
      desc = "Buffer keymaps (which-key)",
    },
  },
}
