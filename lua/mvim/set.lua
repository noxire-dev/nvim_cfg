vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- No plugin here uses these hosts; probing for Python cost 250ms on the first .py file.
vim.g.loaded_python3_provider = 0
vim.g.loaded_node_provider = 0
vim.g.loaded_ruby_provider = 0
vim.g.loaded_perl_provider = 0

vim.opt.nu = true
vim.opt.relativenumber = true

vim.opt.tabstop = 2
vim.opt.softtabstop = 2
vim.opt.shiftwidth = 2
vim.opt.expandtab = true

vim.opt.smartindent = true
vim.opt.wrap = false

vim.opt.swapfile = false
vim.opt.backup = false
vim.opt.undodir = vim.fn.stdpath("data") .. "/undodir"
vim.opt.undofile = true
vim.opt.confirm = true

-- Copy and paste use the system clipboard. Scheduled because finding the provider is slow.
vim.schedule(function() vim.opt.clipboard = "unnamedplus" end)

vim.opt.hlsearch = true -- <Esc> clears it
vim.opt.incsearch = true
vim.opt.ignorecase = true
vim.opt.smartcase = true

vim.opt.termguicolors = true
vim.opt.winborder = "single"
vim.opt.pumheight = 8 -- rows in the completion menu
-- Cursor takes its colour from the theme (needs a terminal that supports it, Windows Terminal does).
vim.opt.guicursor = "n-v-c-sm:block-Cursor,i-ci-ve:ver25-Cursor,r-cr-o:hor20-Cursor,t:block-blinkon500-blinkoff500-TermCursor"

vim.opt.scrolloff = 8
vim.opt.signcolumn = "yes"
vim.opt.isfname:append("@-@")

vim.opt.updatetime = 200
vim.opt.timeoutlen = 300
vim.opt.colorcolumn = "100"

vim.opt.splitright = true
vim.opt.splitbelow = true

vim.opt.cursorline = true
vim.opt.showmode = false
vim.opt.laststatus = 3
vim.opt.cmdheight = 1
-- Neovim 0.12 message UI: messages float bottom-right instead of asking for Enter, so the bottom row stays free for typing.
-- No box around them: a raised strip with one accent bar on the left.
vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("mvim_messages", { clear = true }),
  pattern = "msg",
  callback = function()
    local win = vim.api.nvim_get_current_win()
    vim.wo[win][0].winhighlight = "Normal:MsgFloat,NormalFloat:MsgFloat,FloatBorder:MsgFloatBar,Search:,CurSearch:,IncSearch:"
    vim.api.nvim_win_set_config(win, { border = { "", "", "", " ", "", "", "", "▎" } })
  end,
})
require("vim._core.ui2").enable({ msg = { targets = "msg" } })
vim.opt.fillchars = { eob = " ", vert = "│" }
vim.opt.shortmess:append("WIcC")
