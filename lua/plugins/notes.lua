-- lua/plugins/notes.lua
return {
  -- Neorg (keep if you want .norg workspace)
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

  -- Glow preview (no npm)
  {
    "ellisonleao/glow.nvim",
    ft = { "markdown" },
    cmd = { "Glow" }, -- plugin loads when you call :Glow
    config = function()
      require("glow").setup({
        width = 80,     -- floating window width
        height = 20,    -- floating window height
        style = "dark", -- "dark" or "light" (affects glow theme)
        pager = false,  -- use internal floating window (true uses $PAGER)
      })
    end,
  },
}

