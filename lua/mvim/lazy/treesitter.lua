local parsers = {
  "c", "lua", "vim", "vimdoc", "query",
  "go", "python",
  "javascript", "typescript", "tsx",
  "html", "css", "json", "yaml", "toml", "bash", "sql", "diff",
  "markdown", "markdown_inline",
}

return {
  {
    -- `main` is the branch for Neovim 0.12; `master` crashes on markdown code fences there.
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    build = ":TSUpdate",
    config = function()
      require("nvim-treesitter").install(parsers)
      vim.api.nvim_create_autocmd("FileType", {
        group = vim.api.nvim_create_augroup("mvim_treesitter", { clear = true }),
        callback = function(ev)
          pcall(vim.treesitter.start, ev.buf) -- no parser: keep the regex highlighting
        end,
      })
    end,
  },
  {
    "nvim-treesitter/nvim-treesitter-textobjects",
    branch = "main",
    event = "VeryLazy",
    config = function()
      require("nvim-treesitter-textobjects").setup({
        select = { lookahead = true },
        move = { set_jumps = true },
      })
      local function select(lhs, query, desc)
        vim.keymap.set({ "x", "o" }, lhs, function()
          require("nvim-treesitter-textobjects.select").select_textobject(query, "textobjects")
        end, { desc = desc })
      end
      for key, name in pairs({ f = "function", c = "class", a = "parameter", o = "block" }) do
        select("a" .. key, "@" .. name .. ".outer", "a " .. name)
        select("i" .. key, "@" .. name .. ".inner", "inner " .. name)
      end
      for key, query in pairs({ f = "@function.outer", c = "@class.outer", a = "@parameter.inner" }) do
        local name = query:match("@(%w+)")
        vim.keymap.set({ "n", "x", "o" }, "]" .. key, function()
          require("nvim-treesitter-textobjects.move").goto_next_start(query, "textobjects")
        end, { desc = "Next " .. name })
        vim.keymap.set({ "n", "x", "o" }, "[" .. key, function()
          require("nvim-treesitter-textobjects.move").goto_previous_start(query, "textobjects")
        end, { desc = "Prev " .. name })
      end
    end,
  },
}
