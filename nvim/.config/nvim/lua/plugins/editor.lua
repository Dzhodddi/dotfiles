local map = vim.keymap.set

-- File explorer: edit directories like a buffer
require("oil").setup({
  columns = { "icon" },
  view_options = { show_hidden = true },
})
map("n", "-", "<cmd>Oil<cr>", { desc = "Open parent directory" })

-- Fuzzy finder
require("telescope").setup({})
local tb = require("telescope.builtin")
map("n", "<leader><leader>", tb.buffers, { desc = "Find buffers" })
map("n", "<leader>/", tb.current_buffer_fuzzy_find, { desc = "Search in buffer" })
map("n", "<leader>ff", tb.find_files, { desc = "Find files" })
map("n", "<leader>fg", tb.live_grep, { desc = "Grep in project" })
map("n", "<leader>fw", tb.grep_string, { desc = "Grep word under cursor" })
map("n", "<leader>fb", tb.buffers, { desc = "Find buffers" })
map("n", "<leader>fr", tb.oldfiles, { desc = "Recent files" })
map("n", "<leader>fh", tb.help_tags, { desc = "Help pages" })
map("n", "<leader>fk", tb.keymaps, { desc = "Keymaps" })
map("n", "<leader>fd", tb.diagnostics, { desc = "Diagnostics" })
map("n", "<leader>fs", tb.resume, { desc = "Resume last search" })

-- Git
require("gitsigns").setup({
  on_attach = function(buf)
    local gs = require("gitsigns")
    local bmap = function(lhs, rhs, desc) map("n", lhs, rhs, { buffer = buf, desc = desc }) end
    bmap("]h", function() gs.nav_hunk("next") end, "Next git hunk")
    bmap("[h", function() gs.nav_hunk("prev") end, "Previous git hunk")
    bmap("<leader>gs", gs.stage_hunk, "Stage hunk")
    bmap("<leader>gr", gs.reset_hunk, "Reset hunk")
    bmap("<leader>gp", gs.preview_hunk, "Preview hunk")
    bmap("<leader>gb", gs.blame_line, "Blame line")
    bmap("<leader>gd", gs.diffthis, "Diff file")
  end,
})

require("nvim-autopairs").setup({})
