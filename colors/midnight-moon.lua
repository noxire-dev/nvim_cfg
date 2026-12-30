-- Midnight Moon Ukiyo, on top of kanagawa-wave. Plain :colorscheme kanagawa stays stock.
-- Every colour is copied from one of two files; do not add others:
--   p (interface): ~/.t3/userdata/themes/kanagawa-ukiyo.json
--   c (code): "Pierre Dark", built into T3 Code. T3 colours code with it whatever the theme file says.
-- The VSCode theme (noxire-dev/midnight-theme) was only the starting point; the T3 look wins.
local p = {
  bg = "#16161d", slab = "#0e0e13", deep = "#0b0b10", overlay = "#14141a", surface = "#1b1b23",
  raised = "#23232e", raised2 = "#2b2b38", border = "#2b2b38", dim = "#54546d",
  fg = "#e2ddc6", bold = "#f0ebd6", muted = "#a8a28c", comment = "#8a8475",
  accent = "#7aa89f", blue = "#7e9cd8", red = "#ff5d62", yellow = "#e6c384", green = "#98bb6c",
  lavender = "#9cabca", search = "#2d4f67", term_fg = "#dcd7ba",
  red_bg = "#2a1619", yellow_bg = "#2a2114", green_bg = "#182214", accent_bg = "#192725",
}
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
          bg_m3 = p.deep, bg_m2 = p.slab, bg_m1 = p.overlay, bg = p.bg, bg_p1 = p.raised, bg_p2 = p.raised2,
          special = p.accent, nontext = p.dim, whitespace = p.border,
          bg_search = p.search, bg_visual = p.raised2,
          pmenu = { fg = p.fg, fg_sel = "none", bg = p.raised, bg_sel = p.raised2, bg_sbar = p.raised, bg_thumb = p.border },
          float = { fg = p.fg, bg = p.slab, fg_border = p.border, bg_border = p.slab },
        },
        syn = {
          string = c.string, variable = c.variable, number = c.number, constant = c.constant, identifier = c.variable,
          parameter = c.param, fun = c.func, statement = c.keyword, keyword = c.keyword, operator = c.operator,
          preproc = c.keyword, type = c.type, regex = c.regex, deprecated = c.comment, comment = c.comment,
          punct = c.punct, special1 = c.builtin, special2 = c.keyword, special3 = c.keyword,
        },
        diag = { error = p.red, warning = p.yellow, ok = p.green, info = p.blue, hint = p.accent },
        vcs = { added = p.green, removed = p.red, changed = p.blue },
        diff = { add = p.green_bg, delete = p.red_bg, change = p.accent_bg, text = p.search },
        term = {
          p.raised, p.red, p.green, p.yellow, p.blue, c.type, p.accent, p.term_fg,
          p.comment, p.red, p.green, p.yellow, p.blue, c.type, p.accent, p.bold,
          c.number, p.red,
        },
      },
    },
  },
  overrides = function()
    local slab = { bg = p.slab }
    -- gitsigns would mix its own darker shades for staged lines
    local staged = {}
    for _, kind in ipairs({ "Add", "Change", "Delete", "Changedelete", "Topdelete", "Untracked" }) do
      for _, part in ipairs({ "", "Nr", "Cul" }) do staged["GitSignsStaged" .. kind .. part] = { fg = p.comment } end
    end
    return vim.tbl_extend("error", code_highlights(), staged, {
      Cursor = { fg = p.deep, bg = p.blue },
      Search = { fg = p.fg, bg = p.search },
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
      NonText = { fg = p.dim },

      MiniStatuslineModeNormal = { fg = p.deep, bg = p.accent, bold = true },
      MiniStatuslineModeInsert = { fg = p.deep, bg = p.green, bold = true },
      MiniStatuslineModeVisual = { fg = p.deep, bg = c.func, bold = true },
      MiniStatuslineModeReplace = { fg = p.deep, bg = p.red, bold = true },
      MiniStatuslineModeCommand = { fg = p.deep, bg = p.blue, bold = true },
      MiniStatuslineModeOther = { fg = p.deep, bg = p.lavender, bold = true },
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

      Added = { fg = p.green },
      Changed = { fg = p.blue },
      Removed = { fg = p.red },
      OkMsg = { fg = p.green },
      DiagnosticUnderlineOk = { sp = p.green, underline = true },
      DiagnosticDeprecated = { sp = p.red, strikethrough = true },

      DiagnosticSignError = { fg = p.red, bg = p.bg },
      DiagnosticSignWarn = { fg = p.yellow, bg = p.bg },
      DiagnosticSignInfo = { fg = p.blue, bg = p.bg },
      DiagnosticSignHint = { fg = p.accent, bg = p.bg },
      DiagnosticVirtualTextError = { fg = p.red, bg = p.red_bg },
      DiagnosticVirtualTextWarn = { fg = p.yellow, bg = p.yellow_bg },
      DiagnosticVirtualTextInfo = { fg = p.blue, bg = p.surface },
      DiagnosticVirtualTextHint = { fg = p.accent, bg = p.accent_bg },

      IblIndent = { fg = p.border },
      IblScope = { fg = p.dim },
    })
  end,
})
kanagawa.load("wave")
kanagawa.config = stock
-- Treesitter alone decides code colours: language servers would repaint names a moment later.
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
