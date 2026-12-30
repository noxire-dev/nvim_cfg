-- Midnight Moon Ukiyo: kanagawa-wave, darker, matched to the T3 Code theme of the same name.
-- Loaded with :colorscheme midnight-moon. Plain :colorscheme kanagawa stays stock.
local p = {
  bg = "#16161d", slab = "#0e0e13", deep = "#0b0b10",
  raised = "#23232e", raised2 = "#2b2b38", border = "#2b2b38",
  fg = "#e2ddc6", bold = "#f0ebd6", muted = "#a8a28c", comment = "#8a8475",
  accent = "#7aa89f", blue = "#7e9cd8", red = "#ff5d62", yellow = "#e6c384", green = "#98bb6c",
  violet = "#957fb8", lavender = "#9cabca", sky = "#7fb4ca",
}

local kanagawa = require("kanagawa")
local stock = vim.deepcopy(kanagawa.config)

kanagawa.setup({
  commentStyle = { italic = false },
  keywordStyle = { italic = false },
  colors = {
    theme = {
      all = {
        ui = {
          fg = p.fg, fg_dim = p.muted, fg_reverse = p.deep,
          bg_dim = p.slab, bg_gutter = p.bg,
          bg_m3 = p.deep, bg_m2 = p.slab, bg_m1 = "#121218", bg = p.bg, bg_p1 = p.raised, bg_p2 = p.raised2,
          special = p.accent, nontext = "#54546d", whitespace = p.border,
          bg_search = p.blue, bg_visual = p.raised2,
          pmenu = { fg = p.fg, fg_sel = "none", bg = p.raised, bg_sel = p.raised2, bg_sbar = p.raised, bg_thumb = p.border },
          float = { fg = p.fg, bg = p.slab, fg_border = p.border, bg_border = p.slab },
        },
        -- Yellow is for warnings only: fields, operators and regexes get other colours.
        syn = { identifier = p.lavender, operator = p.lavender, regex = p.sky, comment = p.comment, special3 = "#e46876" },
        diag = { error = p.red, warning = p.yellow, ok = p.green },
        vcs = { added = p.green, removed = p.red, changed = p.blue },
        diff = { text = "#2d4f67" },
        term = {
          p.raised, "#e46876", p.green, p.yellow, p.blue, p.violet, p.accent, p.fg,
          p.comment, p.red, "#a9c98a", "#f0d49a", p.sky, "#b8a5d9", "#8fc0b5", p.bold,
          "#ffa066", "#ff7a7e",
        },
      },
    },
  },
  overrides = function()
    local slab = { bg = p.slab }
    return {
      Cursor = { fg = p.deep, bg = p.blue },
      Search = { fg = p.deep, bg = p.blue },
      IncSearch = { fg = p.deep, bg = p.blue, bold = true },
      CurSearch = { fg = p.deep, bg = p.blue, bold = true },
      CursorLine = { bg = p.raised },
      LineNr = { fg = p.comment, bg = p.bg },
      CursorLineNr = { fg = p.accent, bg = p.bg, bold = true },
      SignColumn = { bg = p.bg },
      MatchParen = { fg = p.accent, bg = p.raised2, bold = true },
      ModeMsg = { fg = p.accent, bold = true },
      LspSignatureActiveParameter = { fg = p.blue, bold = true },
      Bold = { fg = p.bold, bold = true },
      ["@markup.strong"] = { fg = p.bold, bold = true },
      ["@markup.italic"] = { italic = false },
      Italic = { italic = false },
      ["@variable.builtin"] = { fg = "#e46876", italic = false },
      FloatTitle = { fg = p.accent, bg = p.slab, bold = true },
      PmenuBorder = { fg = p.border, bg = p.raised },
      StatusLine = { fg = p.muted, bg = p.slab },
      StatusLineNC = { fg = p.comment, bg = p.slab },
      MsgArea = { fg = p.muted },
      WinSeparator = { fg = p.border },
      TabLineSel = { fg = p.bold, bg = p.bg, bold = true },
      TabLine = { fg = p.muted, bg = p.slab },
      TabLineFill = slab,
      Comment = { fg = p.comment },
      NonText = { fg = "#54546d" },

      MiniStatuslineModeNormal = { fg = p.deep, bg = p.accent, bold = true },
      MiniStatuslineModeInsert = { fg = p.deep, bg = p.green, bold = true },
      MiniStatuslineModeVisual = { fg = p.deep, bg = p.violet, bold = true },
      MiniStatuslineModeReplace = { fg = p.deep, bg = p.red, bold = true },
      MiniStatuslineModeCommand = { fg = p.deep, bg = p.blue, bold = true },
      MiniStatuslineModeOther = { fg = p.deep, bg = p.sky, bold = true },
      MiniStatuslineDevinfo = { fg = p.muted, bg = p.raised },
      MiniStatuslineFileinfo = { fg = p.muted, bg = p.raised },
      MiniStatuslineFilename = { fg = p.muted, bg = p.slab },
      MiniStatuslineInactive = { fg = p.comment, bg = p.slab },

      TelescopeNormal = slab,
      TelescopeBorder = { fg = p.border, bg = p.slab },
      TelescopeTitle = { fg = p.accent, bold = true },
      TelescopePromptPrefix = { fg = p.accent },
      TelescopeSelection = { fg = p.bold, bg = p.raised2 },
      TelescopeSelectionCaret = { fg = p.accent, bg = p.raised2 },
      TelescopeMatching = { fg = p.blue, bold = true },
      TelescopeResultsComment = { fg = p.comment },

      WhichKey = { fg = p.accent },
      WhichKeyGroup = { fg = p.blue },
      WhichKeyDesc = { fg = p.fg },
      WhichKeySeparator = { fg = p.comment },
      WhichKeyNormal = slab,
      TroubleNormal = slab,
      TroubleNormalNC = slab,
      LazyNormal = slab,
      MasonNormal = slab,

      CmpItemAbbrMatch = { fg = p.blue, bold = true },
      CmpItemAbbrMatchFuzzy = { fg = p.blue },
      CmpItemAbbrDeprecated = { fg = p.comment, strikethrough = true },
      CmpItemMenu = { fg = p.comment },

      GitSignsAdd = { fg = p.green, bg = p.bg },
      GitSignsChange = { fg = p.blue, bg = p.bg },
      GitSignsDelete = { fg = p.red, bg = p.bg },

      DiagnosticSignError = { fg = p.red, bg = p.bg },
      DiagnosticSignWarn = { fg = p.yellow, bg = p.bg },
      DiagnosticSignInfo = { fg = "#658594", bg = p.bg },
      DiagnosticSignHint = { fg = "#6a9589", bg = p.bg },
      DiagnosticVirtualTextError = { fg = p.red, bg = "#2a1a1f" },
      DiagnosticVirtualTextWarn = { fg = p.yellow, bg = "#29251c" },
      DiagnosticVirtualTextInfo = { fg = "#8ba4b0", bg = "#1a2128" },
      DiagnosticVirtualTextHint = { fg = "#8fc0b5", bg = "#1a2423" },

      IblIndent = { fg = p.border },
      IblScope = { fg = "#54546d" },
    }
  end,
})
kanagawa.load("wave")
kanagawa.config = stock
vim.g.colors_name = "midnight-moon"

-- Terminals (the Claude panel included) sit on the slab colour, like a sidebar.
local group = vim.api.nvim_create_augroup("midnight_moon", { clear = true })
local function slab_term(win)
  if vim.g.colors_name == "midnight-moon" then
    vim.wo[win].winhighlight = "Normal:NormalFloat"
  end
end
vim.api.nvim_create_autocmd("TermOpen", {
  group = group,
  callback = function() slab_term(0) end,
})
for _, win in ipairs(vim.api.nvim_list_wins()) do
  if vim.bo[vim.api.nvim_win_get_buf(win)].buftype == "terminal" then slab_term(win) end
end
