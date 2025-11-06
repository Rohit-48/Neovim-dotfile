-- lua/giyu/init.lua
-- Load editor options and keymaps first so plugins can rely on them if needed
require("giyu.options")
require("giyu.keymaps")

-- LSP wiring (lightweight)
require("giyu.lsp")

-- Tell lazy.nvim to load plugin specs from lua/lazy/lazy.lua
-- Using import style so lazy can treat plugin groups modularly
require("lazy").setup({
  spec = {
    { import = "plugins.ui" },
    { import = "plugins.lsp" },
    { import = "plugins.notes" },
  },
  defaults = { lazy = true, version = "*" },
  change_detection = { notify = false },
})

