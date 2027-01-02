-- Throw-away code: <leader>n + a language, or just `:setf python` in an unnamed buffer.
-- Language servers need a file name, so the buffer gets one in its own folder in nvim-data,
-- and saves itself there. :q never asks, and `:saveas name.py` keeps it for real.
local root = vim.fn.stdpath("data") .. "/scratch" -- not cache: on Windows that is Temp, which gets cleaned

local langs = {
  { key = "p", ft = "python", ext = "py" },
  { key = "t", ft = "typescript", ext = "ts" },
  { key = "j", ft = "javascript", ext = "js" },
  { key = "x", ft = "typescriptreact", ext = "tsx", desc = "tsx" },
  { key = "g", ft = "go", ext = "go" },
  { key = "l", ft = "lua", ext = "lua" },
  { key = "h", ft = "html", ext = "html" },
  { key = "c", ft = "css", ext = "css" },
  { key = "s", ft = "sql", ext = "sql" },
  { key = "b", ft = "sh", ext = "sh", desc = "bash" },
  { key = "o", ft = "json", ext = "json" },
  { key = "m", ft = "markdown", ext = "md" },
}
local ext_of = {}
for _, lang in ipairs(langs) do ext_of[lang.ft] = lang.ext end

-- What a language server wants to see next to a lone file.
local ts = { "tsconfig.json", '{ "compilerOptions": { "target": "esnext", "module": "esnext", "moduleResolution": "bundler",'
  .. ' "moduleDetection": "force", "jsx": "preserve", "strict": true, "allowJs": true, "checkJs": true, "noEmit": true } }' }
local project = {
  go = { "go.mod", "module scratch" },
  lua = { ".luarc.json", '{ "runtime.version": "LuaJIT" }' }, -- without one, lua_ls reports no errors at all
  ts = ts, tsx = ts, js = ts,
}

local function is_unnamed(buf)
  return vim.api.nvim_buf_get_name(buf) == "" and vim.bo[buf].buftype == "" and vim.bo[buf].buflisted
end

local group = vim.api.nvim_create_augroup("mvim_scratch", { clear = true })

local function adopt(buf, ext)
  vim.fn.mkdir(root, "p")
  local dir = assert(vim.uv.fs_mkdtemp(root .. "/" .. os.date("%Y-%m-%d") .. "-XXXXXX"))
  if project[ext] then vim.fn.writefile({ project[ext][2] }, dir .. "/" .. project[ext][1]) end
  vim.api.nvim_buf_set_name(buf, dir .. "/scratch." .. ext)

  local name = vim.api.nvim_buf_get_name(buf)
  local function save()
    if vim.bo[buf].modified then
      vim.api.nvim_buf_call(buf, function() vim.cmd("silent! noautocmd write!") end) -- no formatting while typing
    end
  end
  save()
  vim.b[buf].mvim_scratch = true -- the statusline then shows only the file name
  vim.api.nvim_create_autocmd({ "TextChanged", "InsertLeave", "BufLeave", "QuitPre" }, {
    group = group,
    buffer = buf,
    callback = function()
      if vim.api.nvim_buf_get_name(buf) ~= name then -- :saveas made it a real file
        vim.b[buf].mvim_scratch = nil
        return true
      end
      save()
    end,
  })
end

-- Registered before the LSP's own FileType handler, so the name is there when servers start.
vim.api.nvim_create_autocmd("FileType", {
  group = group,
  callback = function(ev)
    local ext = ext_of[ev.match]
    if ext and is_unnamed(ev.buf) then adopt(ev.buf, ext) end
  end,
})

for _, lang in ipairs(langs) do
  vim.keymap.set("n", "<leader>n" .. lang.key, function()
    if not is_unnamed(0) then vim.cmd.enew() end
    vim.bo.filetype = lang.ft
  end, { desc = lang.desc or lang.ft })
end
