local map = vim.keymap.set

-- Rule: everything custom lives under <leader>, [ ], g or Ctrl/Alt, named after what it does.
-- Plain Vim keys keep their Vim meaning, except x (throw-away operator) and c (does not touch the clipboard).

-- Registers: d cuts, as in Vim. x is the same operator but throws the text away
-- (xx line, xiw word, xl one character, X to end of line). c also throws away.
-- So y, d and the clipboard only ever hold text you meant to keep.
map({ "n", "x" }, "x", '"_d', { desc = "Throw away (xx = line)" })
map({ "n", "x" }, "X", '"_D', { desc = "Throw away to end of line" })
map("o", "x", function()
  -- the second x of xx: after "_d, d means "this line"
  return (vim.v.operator == "d" and vim.v.register == "_") and "d" or "<Esc>"
end, { expr = true, desc = "which_key_ignore" })
map({ "n", "x" }, "c", '"_c', { desc = "which_key_ignore" })
map({ "n", "x" }, "C", '"_C', { desc = "which_key_ignore" })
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
map({ "n", "i", "x" }, "<C-s>", "<Esc><cmd>w<CR>", { desc = "Save" })
map("n", "<leader>r", [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]], { desc = "Replace word under cursor" })

map("ca", "qw", function() return vim.fn.getcmdtype() == ":" and vim.fn.getcmdline() == "qw" and "wq" or "qw" end,
  { expr = true, desc = "Typo for :wq" })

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
