-- add this inside the returned table in lua/plugins/utils.lua
{
  "ThePrimeagen/harpoon",
  dependencies = { "nvim-lua/plenary.nvim" },
  config = function()
    local ok_mark, mark = pcall(require, "harpoon.mark")
    local ok_ui, ui = pcall(require, "harpoon.ui")
    if not ok_mark or not ok_ui then
      vim.notify("Harpoon failed to load", vim.log.levels.WARN)
      return
    end

    -- basic setup + keymaps
    local harpoon_ok, harpoon = pcall(require, "harpoon")
    if harpoon_ok and type(harpoon.setup) == "function" then
      harpoon.setup({ menu = { width = 80, height = 15 } })
    end

    vim.keymap.set("n", "<leader>ha", function() pcall(mark.add_file) end, { desc = "Harpoon: add file" })
    vim.keymap.set("n", "<leader>hh", function() pcall(ui.toggle_quick_menu) end, { desc = "Harpoon: menu" })
    vim.keymap.set("n", "<leader>1", function() pcall(ui.nav_file, 1) end, { desc = "Harpoon: file 1" })
  end,
},

