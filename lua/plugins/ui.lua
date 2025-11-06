-- ~/.config/nvim/lua/plugins/ui.lua
-- UI & tooling: Catppuccin, Treesitter, Telescope, Neo-tree, Lualine, utilities

return {
  ---------------------------------------------------------------------------
  -- Theme: Catppuccin
  -- Make sure lualine/web-devicons are available first so integrations work
  ---------------------------------------------------------------------------
  {
    "catppuccin/nvim",
    name = "catppuccin",
    lazy = false,        -- load immediately so colorscheme & integrations are applied
    priority = 1000,     -- load early
    dependencies = {
      "nvim-lualine/lualine.nvim",
      "nvim-tree/nvim-web-devicons",
    },
    config = function()
      require("catppuccin").setup({
        flavour = "mocha", -- latte, frappe, macchiato, mocha
        lsp_styles = {
          underlines = {
            errors = { "undercurl" },
            hints = { "undercurl" },
            warnings = { "undercurl" },
            information = { "undercurl" },
          },
        },
        integrations = {
          aerial = true,
          alpha = true,
          cmp = true,
          dashboard = true,
          flash = true,
          fzf = true,
          gitsigns = true,
          headlines = true,
          illuminate = true,
          indent_blankline = { enabled = true },
          leap = true,
          lsp_trouble = true,
          mason = true,
          mini = true,
          navic = { enabled = true, custom_bg = "lualine" },
          neotest = true,
          neotree = true,
          noice = true,
          notify = true,
          snacks = true,
          telescope = true,
          treesitter_context = true,
          which_key = true,
          bufferline = true,
        },
      })
      vim.cmd.colorscheme("catppuccin")
    end,
  },

  ---------------------------------------------------------------------------
  -- Treesitter
  ---------------------------------------------------------------------------
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    config = function()
      require("nvim-treesitter.configs").setup({
        ensure_installed = {
          "lua", "vim", "python", "javascript", "html", "css",
          "c", "cpp", "rust", "bash", "markdown",
        },
        highlight = { enable = true },
        indent = { enable = true },
      })
    end,
  },

  ---------------------------------------------------------------------------
  -- Telescope (file finder)
  ---------------------------------------------------------------------------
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

  ---------------------------------------------------------------------------
  -- File Explorer (Neo-tree)
  ---------------------------------------------------------------------------
  {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-tree/nvim-web-devicons", -- file icons
      "MunifTanjim/nui.nvim",
    },
    cmd = "Neotree",
    keys = {
      { "<leader>e", "<cmd>Neotree toggle<cr>", desc = "Toggle file explorer" },
      { "<leader>re", "<cmd>Neotree reveal<cr>", desc = "Reveal current file" },
    },
    config = function()
      require("neo-tree").setup({
        close_if_last_window = true,
        popup_border_style = "rounded",
        enable_git_status = true,
        enable_diagnostics = true,
        filesystem = {
          follow_current_file = { enabled = true },
          filtered_items = {
            hide_dotfiles = false,
            hide_gitignored = true,
            hide_by_name = { "node_modules", ".git" },
          },
        },
        window = {
          width = 35,
          mappings = {
            ["<space>"] = "none",
          },
        },
        default_component_configs = {
          indent = { padding = 1 },
          icon = { folder_closed = "", folder_open = "", default = "" },
          git_status = {
            symbols = {
              added     = "✚",
              modified  = "",
              deleted   = "✖",
              renamed   = "󰁕",
              untracked = "",
              ignored   = "",
              unstaged  = "",
              staged    = "",
              conflict  = "",
            },
          },
        },
      })
    end,
  },

  ---------------------------------------------------------------------------
  -- Lualine statusline
  ---------------------------------------------------------------------------
  {
    "nvim-lualine/lualine.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      require("lualine").setup({ options = { theme = "catppuccin", section_separators = "", component_separators = "" } })
    end,
  },

  ---------------------------------------------------------------------------
  -- Useful utilities
  ---------------------------------------------------------------------------
  { "nvim-lua/plenary.nvim", lazy = true },
  { "tpope/vim-fugitive", lazy = true },
  { "numToStr/Comment.nvim", config = true }, -- simple comment toggling
}

