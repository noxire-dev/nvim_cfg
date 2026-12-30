local map = vim.keymap.set

-- Rule: everything custom lives under <leader>, [ ], g or Ctrl/Alt, named after what it does.
-- Plain Vim keys keep their Vim meaning, except that d/c/x do not overwrite the copied text.

-- Registers: y copies (to the system clipboard), d/c/x throw away, yd or visual x cuts.
-- A letter register ("ad) is respected. v:register reads " or + when none is given, so "+d also discards.
local function discard(op)
  return function()
    return vim.v.register:match('^["+*]$') and '"_' .. op or op
  end
end
for _, op in ipairs({ "d", "D", "c", "C", "x" }) do
  map("n", op, discard(op), { expr = true, desc = "which_key_ignore" })
end
for _, op in ipairs({ "d", "D", "c", "C" }) do
  map("x", op, discard(op), { expr = true, desc = "which_key_ignore" })
end
map("n", "yd", "d", { desc = "Cut: yank + delete (ydd line, ydiw word)" })
map("x", "p", "P", { desc = "Paste, keep what you copied" })

-- Editing
map("n", "<A-j>", "<cmd>m .+1<CR>==", { desc = "Move line down" })
map("n", "<A-k>", "<cmd>m .-2<CR>==", { desc = "Move line up" })
map("x", "<A-j>", ":m '>+1<CR>gv=gv", { silent = true, desc = "Move selection down" })
map("x", "<A-k>", ":m '<-2<CR>gv=gv", { silent = true, desc = "Move selection up" })
map("x", "<", "<gv", { desc = "Outdent" })
map("x", ">", ">gv", { desc = "Indent" })
map("n", "J", "mzJ`z", { desc = "Join keeping cursor" })
map("i", "<C-c>", "<Esc>")
map("n", "Q", "<nop>")
map({ "n", "i", "x" }, "<C-s>", "<Esc><cmd>w<CR>", { desc = "Save" })
map("n", "<leader>r", [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]], { desc = "Replace word under cursor" })

-- Moving
map("n", "<C-d>", "<C-d>zz", { desc = "Half page down" })
map("n", "<C-u>", "<C-u>zz", { desc = "Half page up" })
map("n", "n", "nzzzv", { desc = "Next match" })
map("n", "N", "Nzzzv", { desc = "Prev match" })
map("n", "<Esc>", "<cmd>nohlsearch<CR>")
map("n", "<leader>e", "<cmd>Explore<CR>", { desc = "File explorer" })

-- Windows
map("n", "<C-h>", "<C-w>h", { desc = "Window left" })
map("n", "<C-j>", "<C-w>j", { desc = "Window down" })
map("n", "<C-k>", "<C-w>k", { desc = "Window up" })
map("n", "<C-l>", "<C-w>l", { desc = "Window right" })

-- Buffers
map("n", "<leader>bb", "<cmd>e #<CR>", { desc = "Back to last buffer" })
map("n", "<leader>bd", "<cmd>bdelete<CR>", { desc = "Delete (close) buffer" })
