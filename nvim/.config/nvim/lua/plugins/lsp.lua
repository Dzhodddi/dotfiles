-- Install language servers with :Mason; installed servers are enabled automatically.
-- Built-in LSP keymaps (Neovim 0.11+): K hover, grn rename, gra code action,
-- grr references, gri implementation, grt type definition, gO symbols, C-s signature.
require("mason").setup()
require("mason-lspconfig").setup({
  ensure_installed = { "lua_ls" },
})

vim.lsp.config("lua_ls", {
  settings = {
    Lua = {
      runtime = { version = "LuaJIT" },
      workspace = { checkThirdParty = false, library = { vim.env.VIMRUNTIME } },
    },
  },
})

vim.diagnostic.config({
  severity_sort = true,
  virtual_text = { spacing = 2 },
  float = { source = "if_many" },
})

vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("user_lsp", { clear = true }),
  callback = function(ev)
    local tb = require("telescope.builtin")
    local map = function(mode, lhs, rhs, desc)
      vim.keymap.set(mode, lhs, rhs, { buffer = ev.buf, desc = desc })
    end
    map("n", "gd", tb.lsp_definitions, "Go to definition")
    map("n", "gD", vim.lsp.buf.declaration, "Go to declaration")
    map("n", "<leader>cr", vim.lsp.buf.rename, "Rename symbol")
    map({ "n", "x" }, "<leader>ca", vim.lsp.buf.code_action, "Code action")
    map("n", "<leader>cf", function() vim.lsp.buf.format({ async = true }) end, "Format buffer")
    map("n", "<leader>cs", tb.lsp_document_symbols, "Document symbols")
    map("n", "<leader>cS", tb.lsp_dynamic_workspace_symbols, "Workspace symbols")
    map("n", "<leader>cR", tb.lsp_references, "References")
    map("n", "<leader>ch", function()
      vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled({ bufnr = ev.buf }), { bufnr = ev.buf })
    end, "Toggle inlay hints")
  end,
})
