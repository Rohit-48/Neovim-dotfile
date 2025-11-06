-- lua/plugins/git.lua
return {
  {
    "NeogitOrg/neogit",
    dependencies = { "nvim-lua/plenary.nvim", "sindrets/diffview.nvim" },
    cmd = "Neogit",
    keys = {
      { "<leader>gs", "<cmd>Neogit kind=tab<cr>", desc = "Open Neogit" },
    },
    config = true,
  },
}

