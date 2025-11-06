-- lua/lazy/lazy.lua
-- returns plugin specs by importing grouped files under lua/plugins/
return {
  -- plugin groups are imported by lazy.nvim; each plugins/*.lua returns a table or tables
  { import = "plugins.ui" },
  { import = "plugins.lsp" },
  { import = "plugins.notes" },
}

