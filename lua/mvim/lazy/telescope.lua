return {
  "nvim-telescope/telescope.nvim",
  dependencies = {
    "nvim-lua/plenary.nvim",
    { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
  },
  config = function()
    local telescope = require("telescope")
    local builtin = require("telescope.builtin")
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

    vim.keymap.set("n", "<leader>pf", builtin.find_files, { desc = "Find files" })
    vim.keymap.set("n", "<C-p>", builtin.git_files, { desc = "Git files" })
    vim.keymap.set("n", "<leader>ps", function()
      builtin.grep_string({ search = vim.fn.input("Grep > ") })
    end, { desc = "Grep prompt" })
    vim.keymap.set("n", "<leader>pg", builtin.live_grep, { desc = "Live grep" })
    vim.keymap.set("n", "<leader>vh", builtin.help_tags, { desc = "Help tags" })
    vim.keymap.set("n", "<leader>vb", builtin.buffers, { desc = "Buffers" })
    vim.keymap.set("n", "<leader>tc", builtin.colorscheme, { desc = "Switch colorscheme" })
  end,
}
