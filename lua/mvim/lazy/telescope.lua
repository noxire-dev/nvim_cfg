return {
  "nvim-telescope/telescope.nvim",
  dependencies = {
    "nvim-lua/plenary.nvim",
    { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
  },
  cmd = "Telescope",
  keys = {
    { "<leader><space>", "<cmd>Telescope find_files<CR>", desc = "Files" },
    { "<leader>/", "<cmd>Telescope current_buffer_fuzzy_find<CR>", desc = "Search in this file" },
    { "<leader>sf", "<cmd>Telescope find_files<CR>", desc = "Files" },
    { "<leader>sg", "<cmd>Telescope live_grep<CR>", desc = "Grep project" },
    { "<leader>sw", "<cmd>Telescope grep_string<CR>", desc = "Word under cursor" },
    { "<leader>sb", "<cmd>Telescope buffers<CR>", desc = "Buffers" },
    { "<leader>sr", "<cmd>Telescope oldfiles<CR>", desc = "Recent files" },
    { "<leader>sl", "<cmd>Telescope resume<CR>", desc = "Last search again" },
    { "<leader>ss", "<cmd>Telescope lsp_document_symbols<CR>", desc = "Symbols in file" },
    { "<leader>sd", "<cmd>Telescope diagnostics<CR>", desc = "Diagnostics" },
    { "<leader>sh", "<cmd>Telescope help_tags<CR>", desc = "Help" },
    { "<leader>sk", "<cmd>Telescope keymaps<CR>", desc = "Keymaps" },
    { "<leader>tc", "<cmd>Telescope colorscheme<CR>", desc = "Colorscheme" },
  },
  config = function()
    local telescope = require("telescope")
    local themes = require("telescope.themes")

    telescope.setup({
      defaults = vim.tbl_extend("force", themes.get_ivy({}), {
        file_ignore_patterns = {
          "%.git/",
          "node_modules/",
          "vendor/",
          "__pycache__/",
          "%.venv/",
          "dist/",
          "build/",
        },
      }),
      extensions = {
        fzf = {
          fuzzy = true,
          override_generic_sorter = true,
          override_file_sorter = true,
          case_mode = "smart_case",
        },
      },
    })

    telescope.load_extension("fzf")
  end,
}
