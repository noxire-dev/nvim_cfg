return {
  "folke/todo-comments.nvim",
  dependencies = { "nvim-lua/plenary.nvim" },
  event = { "BufReadPost", "BufNewFile" },
  cmd = { "TodoTrouble", "TodoTelescope" },
  opts = { signs = false },
  keys = {
    { "]t",         function() require("todo-comments").jump_next() end, desc = "Next todo" },
    { "[t",         function() require("todo-comments").jump_prev() end, desc = "Prev todo" },
    { "<leader>xt", "<cmd>TodoTrouble<CR>",                              desc = "Todo list (Trouble)" },
    { "<leader>pt", "<cmd>TodoTelescope<CR>",                            desc = "Find todos" },
  },
}
