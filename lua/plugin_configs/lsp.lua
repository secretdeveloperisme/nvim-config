require("mason-lspconfig").setup({
  ensure_installed = {
    "lua_ls",
    "clangd",
    "rust_analyzer",
    "jdtls"
  },
})
local on_attach = function(client, bufnr)
  -- format on save
  if client.server_capabilities.documentFormattingProvider then
    vim.api.nvim_create_autocmd("BufWritePre", {
      group = vim.api.nvim_create_augroup("Format", { clear = true }),
      buffer = bufnr,
      callback = function()
        vim.lsp.buf.format()
      end
    })
  end
end

local capabilities = require("cmp_nvim_lsp").default_capabilities()


vim.lsp.config("clangd", {
  on_attach = on_attach,
  capabilities = capabilities,
})

vim.lsp.config("lua_ls", {
  on_attach = on_attach,
  capabilities = capabilities,
})

-- Enable inlay-hint neovim > 0.10

vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled())
-- No need to setup rust lsp because it has been configured in rusttools
vim.lsp.config("rust_analyzer", {
  on_attach = on_attach,
  capabilities = capabilities,
})
