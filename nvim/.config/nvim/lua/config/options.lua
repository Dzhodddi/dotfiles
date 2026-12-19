local opt = vim.opt

-- Line numbers and layout
opt.number = true
opt.relativenumber = true
opt.cursorline = true
opt.signcolumn = "yes"
opt.scrolloff = 8
opt.sidescrolloff = 8
opt.wrap = true
opt.linebreak = true
opt.splitright = true
opt.splitbelow = true

-- Tabs and indentation
opt.tabstop = 2
opt.shiftwidth = 2
opt.expandtab = true
opt.smartindent = true

-- Search
opt.ignorecase = true
opt.smartcase = true
opt.inccommand = "split"

-- Appearance
opt.termguicolors = true
opt.showmode = false -- shown by lualine
opt.winborder = "rounded"
opt.list = true
opt.listchars = { tab = "» ", trail = "·", nbsp = "␣" }

-- Behaviour
opt.clipboard = "unnamedplus"
opt.mouse = "a"
opt.undofile = true
opt.confirm = true
opt.updatetime = 250
opt.timeoutlen = 400
opt.foldlevelstart = 99
