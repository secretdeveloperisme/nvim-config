return {
  -- Mason UI to manage LSP servers, debuggers, formats, lints
  {
    "mason-org/mason.nvim",
    cmd = "Mason",
    keys = { { "<leader>cm", "<cmd>Mason<cr>", desc = "Mason" } },
    build = ":MasonUpdate",
    opts_extend = { "ensure_installed" },
    opts = {
      ensure_installed = {
        "lua-language-server",
        "bash-language-server",
        "clangd",
        "rust-analyzer",
        "jdtls"
      }
    },
    ---@param opts MasonSettings | {ensure_installed: string[]}
    config = function(_, opts)
      require("mason").setup(opts);
      local mr = require("mason-registry")
      mr:on("package:install:success", function()
        vim.defer_fn(function()
          -- trigger FileType event to possibly load this newly installed LSP server
          require("lazy.core.handler.event").trigger({
            event = "FileType",
            buf = vim.api.nvim_get_current_buf(),
          })
        end, 100)
      end)

      mr.refresh(function()
        for _, tool in ipairs(opts.ensure_installed) do
          local p = mr.get_package(tool)
          if not p:is_installed() then
            p:install()
          end
        end
      end)
    end
  },
  {
    "mason-org/mason-lspconfig.nvim",
    opts = {},
    dependencies = {
      { "mason-org/mason.nvim", opts = {} },
      "neovim/nvim-lspconfig",
    },

  },
  -- nvim LSP
  {
    "neovim/nvim-lspconfig",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = {
      "mason.nvim",
      { "mason-org/mason-lspconfig.nvim", config = function() end },
    },
    config = function()
      require("plugin_configs.lsp")
    end,
    keys = {
      -- Displays hover information about the symbol under the cursor
      { 'K',        '<cmd>lua vim.lsp.buf.hover()<cr>',           desc = "Hover" },

      -- Jump to the definition
      { 'gd',       '<cmd>lua vim.lsp.buf.definition()<cr>',      desc = "Go to definition" },

      -- Jump to declaration
      { 'gD',       '<cmd>lua vim.lsp.buf.declaration()<cr>',     desc = "Go to declaration" },

      -- Lists all the implementations for the symbol under the cursor
      { 'gi',       '<cmd>lua vim.lsp.buf.implementation()<cr>',  desc = "List all implementations" },

      -- Jumps to the definition of the type symbol
      { 'go',       '<cmd>lua vim.lsp.buf.type_definition()<cr>', desc = "Jumps to definition" },

      -- Lists all the references
      { 'gr',       '<cmd>lua vim.lsp.buf.references()<cr>',      desc = "List all the references" },

      -- Displays a function's signature information
      { 'gs',       '<cmd>lua vim.lsp.buf.signature_help()<cr>',  desc = "Displays a function's signature information" },

      -- Renames all references to the symbol under the cursor
      { '<F2>',     '<cmd>lua vim.lsp.buf.rename()<cr>',          desc = "Rename symbol" },

      -- Selects a code action available at the current cursor position
      { '<F4>',     '<cmd>lua vim.lsp.buf.code_action()<cr>',     desc = "Select Code actions" },
      { mode = 'x', '<F4>',                                       '<cmd>lua vim.lsp.buf.range_code_action()<cr>' },

      -- Show diagnostics in a floating window
      { 'gl',       '<cmd>lua vim.diagnostic.open_float()<cr>',   desc = "Show diagnostics" },

      -- Move to the previous diagnostic
      { '[d',       '<cmd>lua vim.diagnostic.goto_prev()<cr>',    desc = "Move to the previous diagnostic" },

      -- Move to the next diagnostic
      { ']d',       '<cmd>lua vim.diagnostic.goto_next()<cr>',    desc = "Move to the next diagnostic" },
    }
  },
  {
    "hrsh7th/cmp-nvim-lsp"
  },
  { "onsails/lspkind-nvim" },
  -- LSP diagnostics, code actions, and more via Lua.
  {
    "nvimtools/none-ls.nvim",
    config = function()
      require("plugin_configs.null-ls")
    end,
    dependencies = { "nvim-lua/plenary.nvim" },
  }
}
