-- Core Keymaps (Rider/VSCode style)
local keymap = vim.keymap

-- Set leader key
vim.g.mapleader = " "

-- General keymaps
keymap.set("n", "<Esc>", ":nohl<CR>", { desc = "Clear search highlights" })

-- VSCode/Rider style file operations
keymap.set("n", "<C-s>", "<cmd>w<CR>", { desc = "Save file" })
keymap.set("i", "<C-s>", "<Esc><cmd>w<CR>", { desc = "Save file" })
keymap.set("n", "<C-w>", "<cmd>bd<CR>", { desc = "Close buffer" })
keymap.set("n", "<C-S-w>", "<cmd>qa<CR>", { desc = "Quit all" })

-- File explorer (Rider Alt+1, VSCode Ctrl+B)
keymap.set("n", "<C-b>", "<cmd>NvimTreeToggle<CR>", { desc = "Toggle file explorer" })
keymap.set("n", "<A-1>", "<cmd>NvimTreeToggle<CR>", { desc = "Toggle file explorer" })

-- Tab/Buffer navigation (Rider/VSCode style)
keymap.set("n", "<C-Tab>", "<cmd>bnext<CR>", { desc = "Next buffer" })
keymap.set("n", "<C-S-Tab>", "<cmd>bprevious<CR>", { desc = "Previous buffer" })
keymap.set("n", "<A-Right>", "<cmd>bnext<CR>", { desc = "Next buffer" })
keymap.set("n", "<A-Left>", "<cmd>bprevious<CR>", { desc = "Previous buffer" })

-- Find/Search (VSCode/Rider style)
keymap.set("n", "<C-p>", "<cmd>Telescope find_files<CR>", { desc = "Find files" })
keymap.set("n", "<C-S-f>", "<cmd>Telescope live_grep<CR>", { desc = "Find in files" })
keymap.set("n", "<C-f>", "/", { desc = "Find in current file" })
keymap.set("n", "<C-h>", "<cmd>Telescope oldfiles<CR>", { desc = "Recent files" })

-- Code navigation (Rider style)
keymap.set("n", "<C-S-a>", "<cmd>Telescope commands<CR>", { desc = "Command palette" })
keymap.set("n", "gd", "<cmd>lua vim.lsp.buf.definition()<CR>", { desc = "Go to definition" })
keymap.set("n", "gr", "<cmd>Telescope lsp_references<CR>", { desc = "Find references" })
keymap.set("n", "<A-Enter>", "<cmd>lua vim.lsp.buf.code_action()<CR>", { desc = "Code actions" })
keymap.set("n", "<F2>", "<cmd>lua vim.lsp.buf.rename()<CR>", { desc = "Rename symbol" })
keymap.set("n", "<C-S-k>", "<cmd>lua vim.lsp.buf.hover()<CR>", { desc = "Show hover" })

-- Line manipulation (VSCode/Rider style)
keymap.set("n", "<A-Up>", ":m .-2<CR>==", { desc = "Move line up" })
keymap.set("n", "<A-Down>", ":m .+1<CR>==", { desc = "Move line down" })
keymap.set("v", "<A-Up>", ":m '<-2<CR>gv=gv", { desc = "Move selection up" })
keymap.set("v", "<A-Down>", ":m '>+1<CR>gv=gv", { desc = "Move selection down" })
keymap.set("n", "<C-d>", "yyp", { desc = "Duplicate line" })
keymap.set("v", "<C-d>", "y'>p", { desc = "Duplicate selection" })

-- Comment toggle (Ctrl+/ like VSCode/Rider) - requires comment plugin
keymap.set("n", "<C-/>", "gcc", { desc = "Toggle comment", remap = true })
keymap.set("v", "<C-/>", "gc", { desc = "Toggle comment", remap = true })

-- Window management
keymap.set("n", "<C-\\>", "<C-w>v", { desc = "Split window vertically" })
keymap.set("n", "<C-h>", "<C-w>h", { desc = "Navigate to left window" })
keymap.set("n", "<C-j>", "<C-w>j", { desc = "Navigate to bottom window" })
keymap.set("n", "<C-k>", "<C-w>k", { desc = "Navigate to top window" })
keymap.set("n", "<C-l>", "<C-w>l", { desc = "Navigate to right window" })

-- Undo/Redo (Rider/VSCode style)
keymap.set("n", "<C-z>", "u", { desc = "Undo" })
keymap.set("n", "<C-S-z>", "<C-r>", { desc = "Redo" })
keymap.set("i", "<C-z>", "<Esc>ua", { desc = "Undo" })

-- Select all
keymap.set("n", "<C-a>", "ggVG", { desc = "Select all" })
