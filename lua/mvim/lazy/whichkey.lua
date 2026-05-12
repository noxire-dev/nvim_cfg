return {
  "folke/which-key.nvim",
  event = "VeryLazy",
  opts = {
    delay = 0,
    icons = { mappings = false },
    show_help = false,
    spec = {
      { "<leader>p", group = "project" },
      { "<leader>v", group = "vim/lsp" },
      { "<leader>t", group = "toggle" },
      { "<leader>g", group = "git" },
      { "<leader>h", group = "hunk", mode = { "n", "v" } },
    },
  },
}
