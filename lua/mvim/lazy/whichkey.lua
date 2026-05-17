return {
  "folke/which-key.nvim",
  event = "VeryLazy",
  opts = {
    preset = "helix",
    delay = 0,
    spec = {
      { "<leader>p", group = "project / pick" },
      { "<leader>v", group = "vim / lsp" },
      { "<leader>t", group = "toggle" },
      { "<leader>g", group = "git" },
      { "<leader>h", group = "hunk", mode = { "n", "v" } },
      { "<leader>x", group = "trouble / lists" },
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
