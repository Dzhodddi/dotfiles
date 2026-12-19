-- nvim-treesitter `main` branch: it only installs parsers; highlighting,
-- indent and folds are switched on per buffer below.
require("nvim-treesitter").install({
  "bash", "c", "cpp", "css", "dockerfile", "go", "html", "java", "javascript",
  "json", "lua", "markdown", "markdown_inline", "python", "query", "toml",
  "tsx", "typescript", "vim", "vimdoc", "yaml",
})

vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("user_treesitter", { clear = true }),
  callback = function(ev)
    -- Fails quietly when no parser exists for this filetype
    if not pcall(vim.treesitter.start, ev.buf) then return end
    vim.bo[ev.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
    vim.wo.foldmethod = "expr"
    vim.wo.foldexpr = "v:lua.vim.treesitter.foldexpr()"
  end,
})
