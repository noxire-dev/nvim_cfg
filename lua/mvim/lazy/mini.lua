return {
  {
    "echasnovski/mini.statusline",
    event = "VeryLazy",
    opts = {
      use_icons = true,
      content = {
        -- mode, git, problems, file, line:column. Encoding, line endings and size are left out.
        active = function()
          local sl = MiniStatusline
          local mode, mode_hl = sl.section_mode({ trunc_width = 120 })
          return sl.combine_groups({
            { hl = mode_hl, strings = { mode } },
            { hl = "MiniStatuslineDevinfo", strings = { sl.section_git({ trunc_width = 75 }), sl.section_diagnostics({ trunc_width = 75 }) } },
            "%<",
            { hl = "MiniStatuslineFilename", strings = { vim.b.mvim_scratch and "%t %m" or "%f %m" } },
            "%=",
            { hl = mode_hl, strings = { "%l:%v" } },
          })
        end,
      },
    },
  },
  {
    "echasnovski/mini.pairs",
    event = "InsertEnter",
    opts = {},
  },
  {
    "echasnovski/mini.surround",
    keys = {
      { "gsa", desc = "Add surrounding", mode = { "n", "x" } },
      { "gsd", desc = "Delete surrounding" },
      { "gsr", desc = "Replace surrounding" },
    },
    opts = {
      mappings = {
        add = "gsa",
        delete = "gsd",
        replace = "gsr",
        find = "",
        find_left = "",
        highlight = "",
        update_n_lines = "",
      },
    },
  },
}
