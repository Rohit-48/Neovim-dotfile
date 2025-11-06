-- lua/giyu/lsp.lua
-- Lightweight LSP wiring. For deeper customization expand this.
local ok_mason, mason = pcall(require, "mason")
if ok_mason then
  mason.setup()
end

local ok_mason_lsp, mason_lsp = pcall(require, "mason-lspconfig")
if ok_mason_lsp then
  mason_lsp.setup({
    ensure_installed = { "lua_ls", "pyright", "tsserver", "clangd", "rust_analyzer" }
  })
end

local ok_lsp, lspconfig = pcall(require, "lspconfig")
if not ok_lsp then
  return
end

-- common on_attach
local on_attach = function(client, bufnr)
  local buf_map = function(mode, lhs, rhs) vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, silent = true }) end
  buf_map("n", "gd", "<cmd>lua vim.lsp.buf.definition()<CR>")
  buf_map("n", "K", "<cmd>lua vim.lsp.buf.hover()<CR>")
  buf_map("n", "<leader>rn", "<cmd>lua vim.lsp.buf.rename()<CR>")
  buf_map("n", "<leader>ca", "<cmd>lua vim.lsp.buf.code_action()<CR>")
end

-- capabilities for nvim-cmp
local capabilities = vim.lsp.protocol.make_client_capabilities()
local cmp_ok, cmp_nvim_lsp = pcall(require, "cmp_nvim_lsp")
if cmp_ok then
  capabilities = cmp_nvim_lsp.default_capabilities(capabilities)
end

local servers = { "lua_ls", "tsserver", "pyright", "clangd", "rust_analyzer" }
for _, name in ipairs(servers) do
  if lspconfig[name] then
    lspconfig[name].setup({
      on_attach = on_attach,
      capabilities = capabilities,
    })
  end
end

