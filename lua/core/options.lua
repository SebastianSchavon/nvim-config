-- Core Options
local opt = vim.opt

-- Line numbers
opt.number = true
opt.relativenumber = true

-- Tabs & indentation
opt.tabstop = 4
opt.shiftwidth = 4
opt.expandtab = true
opt.autoindent = true

-- Line wrapping
opt.wrap = false

-- Search settings
opt.ignorecase = true
opt.smartcase = true

-- Cursor line
opt.cursorline = true

-- Appearance
opt.termguicolors = true
opt.background = "dark"
opt.signcolumn = "yes"

-- Backspace
opt.backspace = "indent,eol,start"

-- Clipboard
opt.clipboard:append("unnamedplus")

-- Split windows
opt.splitright = true
opt.splitbelow = true

-- Swapfile
opt.swapfile = false

-- File encoding
opt.encoding = "utf-8"
opt.fileencoding = "utf-8"

-- Completion
opt.completeopt = "menu,menuone,noselect"

-- Undo
opt.undofile = true
opt.undodir = vim.fn.stdpath("data") .. "/undo"
