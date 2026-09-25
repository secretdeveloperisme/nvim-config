require("mason-lspconfig").setup({
  ensure_installed = {
    "lua_ls",
    "clangd",
    "rust_analyzer",
    "jdtls"
  },
  automatic_enable = { exclude = { "rust_analyzer" } }
});
--[[ Enable inlay-hint neovim > 0.10  ]]
-- Auto-enable inlay hints on LspAttach
vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(args)
    local client = vim.lsp.get_client_by_id(args.data.client_id)
    if client:supports_method("textDocument/inlayHint") then
      vim.lsp.inlay_hint.enable(true, { bufnr = args.buf })
    end
  end,
})

-- User commands
vim.api.nvim_create_user_command("InlayHintsToggle", function()
  vim.lsp.inlay_hint.enable(
    not vim.lsp.inlay_hint.is_enabled({ bufnr = 0 }),
    { bufnr = 0 }
  )
end, {})

vim.api.nvim_create_user_command("InlayHintsEnable", function()
  vim.lsp.inlay_hint.enable(true, { bufnr = 0 })
end, {})

vim.api.nvim_create_user_command("InlayHintsDisable", function()
  vim.lsp.inlay_hint.enable(false, { bufnr = 0 })
end, {})
local inlay_hints_group = vim.api.nvim_create_augroup('FixInlayHints', { clear = true })

vim.api.nvim_create_autocmd({ 'InsertEnter' }, {
  group = inlay_hints_group,
  callback = function()
    -- Temporarily turn off inlay hints while typing to prevent boundary mismatch errors
    if vim.lsp.inlay_hint then
      vim.lsp.inlay_hint.enable(false, { bufnr = 0 })
    end
  end,
})

vim.api.nvim_create_autocmd({ 'InsertLeave' }, {
  group = inlay_hints_group,
  callback = function()
    -- Re-enable and fresh-render them cleanly upon exiting insert mode
    if vim.lsp.inlay_hint then
      vim.lsp.inlay_hint.enable(true, { bufnr = 0 })
    end
  end,
})
