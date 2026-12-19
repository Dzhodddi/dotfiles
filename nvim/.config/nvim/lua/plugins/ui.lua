require("tokyonight").setup({
  style = "night",
  transparent = true,
  styles = { sidebars = "transparent", floats = "transparent" },
})
vim.cmd.colorscheme("tokyonight-night")

require("lualine").setup({
  options = { theme = "tokyonight", globalstatus = true },
})

local wk = require("which-key")
wk.setup({})
wk.add({
  { "<leader>b", group = "buffer" },
  { "<leader>c", group = "code" },
  { "<leader>f", group = "find" },
  { "<leader>g", group = "git" },
  { "<leader>?", function() wk.show({ global = false }) end, desc = "Buffer keymaps" },
})
