-- Midnight Moon Ukiyo: kanagawa-wave, darker, matched to the T3 Code theme of the same name.
-- Loaded with :colorscheme midnight-moon. Plain :colorscheme kanagawa stays stock.
local p = {
  bg = "#16161d", slab = "#0e0e13", deep = "#0b0b10",
  raised = "#23232e", raised2 = "#2b2b38", border = "#2b2b38",
  fg = "#e2ddc6", bold = "#f0ebd6", muted = "#a8a28c", comment = "#8a8475",
  accent = "#7aa89f", blue = "#7e9cd8", red = "#ff5d62", yellow = "#e6c384", green = "#98bb6c",
  violet = "#957fb8", lavender = "#9cabca", sky = "#7fb4ca",
}

-- Code colours. T3 Code does not take these from the theme: it always uses its built-in "Pierre Dark".
-- Copied from its pierre-dark palette, so the same code looks the same in both.
local c = {
  comment = "#737373", string = "#5ecc71", escape = "#61d5c0", regex = "#64d1db", number = "#68cdf2",
  constant = "#ffd452", keyword = "#ff678d", operator = "#08c0ef", func = "#9d6afb", type = "#d568ea",
  variable = "#ffa359", builtin = "#ffab16", param = "#a3a3a3", punct = "#636363",
  tag = "#ff855e", attr = "#60d199", decorator = "#69b1ff", url = "#009fff",
}
local function code_highlights()
  local groups = {
    [c.comment] = "Comment @comment @markup.quote @markup.strikethrough",
    [c.string] = "String @string @string.documentation @markup.raw",
    [c.escape] = "SpecialChar @string.escape @string.special",
    [c.regex] = "@string.regexp",
    [c.number] = "Number Float Boolean @number @number.float @boolean",
    [c.constant] = "Constant @constant @constant.builtin @constant.macro @string.special.symbol",
    [c.keyword] = "Statement Keyword Conditional Repeat Exception PreProc Include StorageClass @keyword @keyword.import"
      .. " @keyword.return @keyword.exception @keyword.function @keyword.conditional @keyword.repeat"
      .. " @keyword.directive @keyword.modifier @keyword.type @keyword.coroutine @punctuation.special @markup.italic",
    [c.operator] = "Operator @operator @keyword.operator",
    [c.func] = "Function @function @function.call @function.builtin @function.method @function.method.call @markup.link.label",
    [c.type] = "Type Structure Typedef @type @type.builtin @type.definition @constructor",
    [c.variable] = "Identifier @variable @variable.member @property",
    [c.builtin] = "Special @variable.builtin @module @module.builtin @label",
    [c.param] = "@variable.parameter @variable.parameter.builtin",
    [c.punct] = "Delimiter @punctuation @punctuation.bracket @punctuation.delimiter @tag.delimiter @constructor.lua",
    [c.tag] = "Tag @tag @tag.builtin @markup.list",
    [c.attr] = "@tag.attribute",
    [c.decorator] = "@attribute @attribute.builtin",
    [c.url] = "@markup.link.url @string.special.url",
  }
  local out = {
    ["@markup.heading"] = { fg = c.tag, bold = true },
    ["@markup.strong"] = { fg = c.constant, bold = true },
  }
  for color, names in pairs(groups) do
    for name in names:gmatch("%S+") do out[name] = { fg = color, italic = false } end
  end
  return out
end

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
    return vim.tbl_extend("error", code_highlights(), {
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
      Italic = { italic = false },
      FloatTitle = { fg = p.accent, bg = p.slab, bold = true },
      PmenuBorder = { fg = p.border, bg = p.raised },
      StatusLine = { fg = p.muted, bg = p.slab },
      StatusLineNC = { fg = p.comment, bg = p.slab },
      MsgArea = { fg = p.muted },
      MsgFloat = { fg = p.fg, bg = p.raised },
      MsgFloatBar = { fg = p.accent, bg = p.raised },
      WinSeparator = { fg = p.border },
      TabLineSel = { fg = p.bold, bg = p.bg, bold = true },
      TabLine = { fg = p.muted, bg = p.slab },
      TabLineFill = slab,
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
    })
  end,
})
kanagawa.load("wave")
kanagawa.config = stock
-- Treesitter alone decides code colours, as in T3 Code: language servers would repaint names a moment later.
for _, name in ipairs(vim.fn.getcompletion("@lsp.", "highlight")) do vim.api.nvim_set_hl(0, name, {}) end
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
