-- Plugins are managed by the built-in vim.pack (Neovim 0.12+), see :h vim.pack
--   Update:  :lua vim.pack.update()   then :w to apply, :q to discard
--   Remove:  delete the line below, then :lua vim.pack.del({ "name" })
-- Exact revisions are pinned in nvim-pack-lock.json (keep it in git).

local gh = function(repo) return "https://github.com/" .. repo end

-- Build hooks must be registered before vim.pack.add() to also run on install
vim.api.nvim_create_autocmd("PackChanged", {
  callback = function(ev)
    local name, kind = ev.data.spec.name, ev.data.kind
    if name == "nvim-treesitter" and kind == "update" then
      if not ev.data.active then vim.cmd.packadd("nvim-treesitter") end
      vim.cmd("TSUpdate")
    end
  end,
})

vim.pack.add({
  -- UI
  gh("folke/tokyonight.nvim"),
  gh("nvim-tree/nvim-web-devicons"),
  gh("nvim-lualine/lualine.nvim"),
  gh("folke/which-key.nvim"),

  -- Editor
  gh("nvim-lua/plenary.nvim"),
  gh("nvim-telescope/telescope.nvim"),
  gh("stevearc/oil.nvim"),
  gh("lewis6991/gitsigns.nvim"),
  gh("windwp/nvim-autopairs"),
  { src = gh("nvim-treesitter/nvim-treesitter"), version = "main" },

  -- LSP and completion
  gh("neovim/nvim-lspconfig"),
  gh("mason-org/mason.nvim"),
  gh("mason-org/mason-lspconfig.nvim"),
  gh("rafamadriz/friendly-snippets"),
  { src = gh("saghen/blink.cmp"), version = vim.version.range("1") },
})

require("plugins.ui")
require("plugins.editor")
require("plugins.completion")
require("plugins.lsp") -- before treesitter: mason puts the tree-sitter CLI on PATH
require("plugins.treesitter")
