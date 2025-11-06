-- lua/giyu/keymaps.lua
local map = vim.keymap.set
local opts = { noremap = true, silent = true }

-- easy window navigation
map("n", "<C-h>", "<C-w>h", opts)
map("n", "<C-j>", "<C-w>j", opts)
map("n", "<C-k>", "<C-w>k", opts)
map("n", "<C-l>", "<C-w>l", opts)

-- file finder
map("n", "<leader>ff", "<cmd>Telescope find_files<cr>", opts)
map("n", "<leader>fg", "<cmd>Telescope live_grep<cr>", opts)
map("n", "<leader>fb", "<cmd>Telescope buffers<cr>", opts)
map("n", "<leader>fh", "<cmd>Telescope help_tags<cr>", opts)

-- quick save / quit
map("n", "<leader>w", "<cmd>w<cr>", opts)
map("n", "<leader>q", "<cmd>q<cr>", opts)

-- comment toggle (requires Comment.nvim)
map("n", "gcc", "<cmd>lua require('Comment.api').toggle.linewise.current()<cr>", opts)
map("v", "gc", "<esc><cmd>lua require('Comment.api').toggle.linewise(vim.fn.visualmode())<cr>", opts)


-- Markdown config (i love md notes :) )
-- -- Toggle Glow preview for current file
vim.keymap.set("n", "<leader>mp", function()
  -- if :Glow command exists, just run it
  if vim.fn.exists(":Glow") == 2 then
    vim.cmd("Glow")
    return
  end

  -- else try to lazy-load the plugin then run
  local ok, lazy = pcall(require, "lazy")
  if ok and lazy then
    pcall(function() lazy.load({ plugins = { "glow.nvim" }, wait = 500 }) end)
  end

  -- small delay to let plugin register the command
  vim.defer_fn(function()
    if vim.fn.exists(":Glow") == 2 then
      vim.cmd("Glow")
    else
      vim.notify("Glow: command not available. Is the glow binary installed?", vim.log.levels.ERROR)
    end
  end, 100)
end, { desc = "Toggle Markdown preview (Glow)" })

