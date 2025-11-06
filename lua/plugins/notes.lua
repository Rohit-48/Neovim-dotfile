-- lua/plugins/notes.lua
return {
  -- Neorg (powerful notes system; stores .norg files in a workspace)
  {
    "nvim-neorg/neorg",
    dependencies = { "nvim-lua/plenary.nvim" },
    ft = "norg",
    config = function()
      require("neorg").setup({
        load = {
          ["core.defaults"] = {},
          ["core.concealer"] = {},
          ["core.dirman"] = { config = { workspaces = { notes = "~/notes" } } },
          ["core.integrations.telescope"] = {},
        },
      })
    end,
  },

  -- Markdown preview
  {
    "iamcco/markdown-preview.nvim",
    build = "cd app && npm install",
    ft = "markdown",
  },
}

