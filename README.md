# Neovim Config 

*Modular Neovim configuration focused on programming, note-taking.*

### Directory Structure

```
~/.config/nvim/
├── init.lua
└── lua/
    ├── giyu/
    │   ├── init.lua
    │   ├── keymaps.lua
    │   ├── lsp.lua
    │   └── options.lua
    ├── lazy/
    │   └── lazy.lua
    └── plugins/
        ├── ui.lua
        ├── lsp.lua
        ├── notes.lua
        └── git.lua
```

### Features

- Lazy.nvim for plugin management
- Catppuccin colorscheme with Treesitter, Lualine, Telescope integration
- Neo-tree file explorer with icons and Git
- Gitsigns for in-buffer Git changes
- Neogit and Diffview for Git UI and visual diffs
- Markdown/Note-taking via Neorg or Markdown preview glow plugin
- LSP and Treesitter for syntax highlighting and completion
- Harpoon (optional) for quick file navigation


