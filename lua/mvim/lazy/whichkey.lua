return {
  "folke/which-key.nvim",
  event = "VeryLazy",
  opts = {
    preset = "modern",
    delay = 200,
    spec = {
      { "<leader>p", group = "project / pick" },
      { "<leader>v", group = "vim / lsp" },
      { "<leader>t", group = "toggle" },
      { "<leader>g", group = "git" },
      { "<leader>h", group = "hunk", mode = { "n", "v" } },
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
