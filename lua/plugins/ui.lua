-- lua/plugins/ui.lua
return {
  -- Theme: Catppuccin
  {
    "catppuccin/nvim",
    name = "catppuccin",
    lazy = false,
    priority = 1000,
    config = function()
      require("catppuccin").setup({
        flavour = "mocha",
        integrations = { treesitter = true, lualine = true, telescope = true, cmp = true },
      })
      vim.cmd.colorscheme("catppuccin")
    end,
  },

  -- Treesitter
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    config = function()
      require("nvim-treesitter.configs").setup({
        ensure_installed = { "lua", "python", "javascript", "html", "css", "c", "cpp", "rust", "bash", "markdown" },
        highlight = { enable = true },
        indent = { enable = true },
      })
    end,
  },

  -- Telescope (file finder)
  {
    "nvim-telescope/telescope.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
    cmd = "Telescope",
    config = function()
      require("telescope").setup({
        defaults = { layout_strategy = "horizontal", layout_config = { prompt_position = "top" } },
      })
    end,
  },

  -- Lualine statusline
  {
    "nvim-lualine/lualine.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      require("lualine").setup({ options = { theme = "catppuccin", section_separators = "", component_separators = "" } })
    end,
  },

  -- Useful utilities
  { "nvim-lua/plenary.nvim", lazy = true },
  { "tpope/vim-fugitive", lazy = true },
  { "numToStr/Comment.nvim", config = true }, -- simple comment toggling
}

