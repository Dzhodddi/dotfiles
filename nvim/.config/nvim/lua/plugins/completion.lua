local blink = require("blink.cmp")

blink.setup({
  -- Enter accepts, Tab/S-Tab jump in snippets, C-Space opens menu, C-e closes
  keymap = { preset = "enter" },
  appearance = { nerd_font_variant = "mono" },
  completion = { documentation = { auto_show = true, auto_show_delay_ms = 300 } },
  signature = { enabled = true },
  sources = { default = { "lsp", "path", "snippets", "buffer" } },
  -- Pure Lua matcher: no prebuilt Rust binary to download
  fuzzy = { implementation = "lua" },
})

vim.lsp.config("*", { capabilities = blink.get_lsp_capabilities() })
