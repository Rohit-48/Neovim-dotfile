-- lua/plugins/utils.lua
return {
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

      -- setup
      local harpoon_ok, harpoon = pcall(require, "harpoon")
      if harpoon_ok and type(harpoon.setup) == "function" then
        harpoon.setup({})
      end

      local km = vim.keymap.set
      -- add current file to harpoon
      km("n", "<leader>ha", function() pcall(mark.add_file) end, { desc = "Harpoon: add file" })

      -- toggle harpoon menu
      km("n", "<leader>hh", function() pcall(ui.toggle_quick_menu) end, { desc = "Harpoon: menu" })

      -- quick nav (1..4)
      km("n", "<leader>1", function() pcall(ui.nav_file, 1) end, { desc = "Harpoon: file 1" })
      km("n", "<leader>2", function() pcall(ui.nav_file, 2) end, { desc = "Harpoon: file 2" })
      km("n", "<leader>3", function() pcall(ui.nav_file, 3) end, { desc = "Harpoon: file 3" })
      km("n", "<leader>4", function() pcall(ui.nav_file, 4) end, { desc = "Harpoon: file 4" })
      km("n", "<leader>4", function() pcall(ui.nav_file, 4) end, { desc = "Harpoon: file 4" })
    end,
  },
}
