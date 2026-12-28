local keys = {
  { "<leader>ha", function() require("harpoon"):list():add() end, desc = "Add this file" },
  {
    "<leader>hh",
    function()
      local harpoon = require("harpoon")
      harpoon.ui:toggle_quick_menu(harpoon:list())
    end,
    desc = "Menu",
  },
}
for i = 1, 4 do
  keys[#keys + 1] = { "<leader>" .. i, function() require("harpoon"):list():select(i) end, desc = "Harpoon " .. i }
end

return {
  "ThePrimeagen/harpoon",
  branch = "harpoon2",
  dependencies = { "nvim-lua/plenary.nvim" },
  keys = keys,
  config = function() require("harpoon"):setup() end,
}
