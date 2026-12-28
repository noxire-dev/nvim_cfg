return {
  "coder/claudecode.nvim",
  cmd = { "ClaudeCode", "ClaudeCodeFocus", "ClaudeCodeAdd", "ClaudeCodeSend", "ClaudeCodeStatus" },
  keys = {
    { "<leader>cc", "<cmd>ClaudeCode<CR>", desc = "Claude Code (toggle)" },
    { "<leader>cr", "<cmd>ClaudeCode --resume<CR>", desc = "Resume a session" },
    { "<leader>cl", "<cmd>ClaudeCode --continue<CR>", desc = "Last session" },
    { "<leader>cb", "<cmd>ClaudeCodeAdd %<CR>", desc = "Send this buffer" },
    { "<leader>cs", "<cmd>ClaudeCodeSend<CR>", mode = "x", desc = "Send selection" },
    { "<leader>cs", "<cmd>ClaudeCodeTreeAdd<CR>", ft = "netrw", desc = "Send file" },
    { "<leader>cy", "<cmd>ClaudeCodeDiffAccept<CR>", desc = "Yes, accept diff" },
    { "<leader>cn", "<cmd>ClaudeCodeDiffDeny<CR>", desc = "No, reject diff" },
  },
  opts = {
    focus_after_send = true,
    terminal = {
      provider = "native",
      split_width_percentage = 0.4,
      show_native_term_exit_tip = false,
    },
  },
  config = function(_, opts)
    require("claudecode").setup(opts)

    local group = vim.api.nvim_create_augroup("mvim_claude", { clear = true })
    vim.api.nvim_create_autocmd("FileType", {
      group = group,
      pattern = "claudecode",
      callback = function(ev)
        -- Only <C-h>: Claude itself uses <C-j>, <C-k>, <C-l> and double <Esc>.
        vim.keymap.set("t", "<C-h>", "<C-\\><C-n><C-w>h", { buffer = ev.buf, desc = "Back to code" })
        vim.wo[0][0].number = false
        vim.wo[0][0].relativenumber = false
        vim.wo[0][0].signcolumn = "no"
        vim.wo[0][0].colorcolumn = ""
        vim.bo[ev.buf].buflisted = false
        vim.api.nvim_create_autocmd("WinEnter", {
          group = group,
          buffer = ev.buf,
          command = "startinsert",
        })
      end,
    })

    -- Show Claude's edits in open files while the cursor is still in its panel.
    vim.uv.new_timer():start(1000, 1000, vim.schedule_wrap(function()
      if vim.bo.filetype == "claudecode" then
        vim.cmd("silent! checktime")
      end
    end))
  end,
}
