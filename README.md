# NeoVim Configuration for Windows

My personal NeoVim configuration for Windows 11 with Rider/VSCode-style keybindings.

## Prerequisites

### Required Software

1. **Scoop** (Package manager for Windows)
   ```powershell
   Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
   Invoke-RestMethod -Uri https://get.scoop.sh | Invoke-Expression
   ```

2. **Git**
   ```powershell
   scoop install git
   ```

3. **Neovim**
   ```powershell
   scoop install neovim
   ```

4. **Visual Studio Build Tools** (for telescope-fzf-native)
   - Download and install [Visual Studio Build Tools](https://visualstudio.microsoft.com/downloads/#build-tools-for-visual-studio-2022)
   - During installation, select:
     - ✅ Desktop development with C++
     - ✅ C++ CMake tools for Windows

5. **Node.js** (for LSP servers)
   ```powershell
   scoop install nodejs
   ```

6. **Python** (optional, for Python LSP)
   ```powershell
   scoop install python
   ```

7. **A Nerd Font** (for icons)
   ```powershell
   scoop bucket add nerd-fonts
   scoop install FiraCode-NF
   ```
   Then set it in Windows Terminal settings.

8. **Ripgrep** (for Telescope live_grep)
   ```powershell
   scoop install ripgrep
   ```

## Installation

1. **Backup existing config** (if any):
   ```powershell
   Rename-Item $env:LOCALAPPDATA\nvim $env:LOCALAPPDATA\nvim.backup
   ```

2. **Clone this repository**:
   ```powershell
   git clone https://github.com/YOUR_USERNAME/nvim-config.git $env:LOCALAPPDATA\nvim
   ```

3. **Start Neovim**:
   ```powershell
   nvim
   ```
   
   Lazy.nvim will automatically install all plugins on first launch. Wait for it to complete.

4. **Build telescope-fzf-native**:
   - The build should happen automatically
   - If it fails, open **Developer Command Prompt for VS** and run `nvim`
   - Or manually build:
     ```powershell
     cd $env:LOCALAPPDATA\nvim-data\lazy\telescope-fzf-native.nvim
     cmake -S. -Bbuild -DCMAKE_BUILD_TYPE=Release
     cmake --build build --config Release
     Copy-Item .\build\Release\libfzf.dll .\build\libfzf.dll
     ```

## Features

- 🚀 **Plugin Manager**: [lazy.nvim](https://github.com/folke/lazy.nvim)
- 📁 **File Explorer**: nvim-tree (auto-opens on startup)
- 🔍 **Fuzzy Finder**: Telescope with fzf-native
- 🛠️ **LSP Support**: Native LSP with mason.nvim (OmniSharp for C#/.NET)
- ✨ **Autocompletion**: nvim-cmp
- 🎨 **Syntax Highlighting**: TreeSitter
- 📊 **Status Line**: lualine
- 🎨 **Color Scheme**: TokyoNight
- 💅 **Formatting**: CSharpier for C#

## Keybindings (Rider/VSCode Style)

### File Operations
- `Ctrl+S` - Save file
- `Ctrl+W` - Close buffer
- `Ctrl+Shift+W` - Quit all

### File Explorer
- `Ctrl+B` or `Alt+1` - Toggle file explorer
- Opens automatically on startup

### Find/Search
- `Ctrl+P` - Find files (Quick Open)
- `Ctrl+Shift+F` - Find in files (Live grep)
- `Ctrl+F` - Find in current file
- `Ctrl+H` - Recent files

### Navigation
- `Alt+←/→` - Switch between buffers/tabs
- `Ctrl+Tab` / `Ctrl+Shift+Tab` - Next/Previous buffer
- `gd` - Go to definition
- `gr` - Find references
- `Ctrl+Shift+K` - Show hover documentation

### Code Editing
- `Alt+↑/↓` - Move line up/down
- `Ctrl+D` - Duplicate line/selection
- `Ctrl+/` - Toggle comment
- `F2` - Rename symbol
- `Alt+Enter` - Code actions
- `Ctrl+Z` / `Ctrl+Shift+Z` - Undo/Redo
- `Ctrl+A` - Select all

### Window Management
- `Ctrl+\` - Split vertically
- `Ctrl+H/J/K/L` - Navigate between splits

### Command Palette
- `Ctrl+Shift+A` - Show all commands

## Customization

Configuration is split into modules:

- `init.lua` - Main entry point
- `lua/core/options.lua` - Neovim options
- `lua/core/keymaps.lua` - Keybindings
- `lua/plugins/*.lua` - Plugin configurations

## Troubleshooting

### Telescope fzf-native not loading
```powershell
cd $env:LOCALAPPDATA\nvim-data\lazy\telescope-fzf-native.nvim
cmake -S. -Bbuild -DCMAKE_BUILD_TYPE=Release
cmake --build build --config Release
Copy-Item .\build\Release\libfzf.dll .\build\libfzf.dll
```

### LSP not working
- Run `:Mason` inside Neovim
- Install language servers (e.g., `lua_ls`, `omnisharp`, `tsserver`, `pyright`)

### Icons not showing
- Install a Nerd Font and set it in your terminal

## Useful Commands

- `:Lazy` - Manage plugins
- `:Mason` - Manage LSP servers/formatters
- `:checkhealth` - Check NeoVim setup
- `:LspInfo` - Show LSP status
- `:TSInstallInfo` - Show Treesitter parsers

## Directory Structure

```
nvim/
├── init.lua              # Main config
├── lua/
│   ├── core/
│   │   ├── options.lua   # Neovim settings
│   │   └── keymaps.lua   # Keybindings
│   └── plugins/          # Plugin configs
│       ├── telescope.lua
│       ├── nvim-tree.lua
│       ├── lsp.lua
│       ├── treesitter.lua
│       ├── autocompletion.lua
│       ├── formatting.lua
│       ├── mason.lua
│       ├── colorscheme.lua
│       ├── lualine.lua
│       └── which-key.lua
└── README.md
```

## License

MIT


## Features

- 🚀 **Plugin Manager**: [lazy.nvim](https://github.com/folke/lazy.nvim)
- 📁 **File Explorer**: nvim-tree (auto-opens on startup)
- 🔍 **Fuzzy Finder**: Telescope with fzf-native
- 🛠️ **LSP Support**: Native LSP with mason.nvim (OmniSharp for C#/.NET)
- ✨ **Autocompletion**: nvim-cmp
- 🎨 **Syntax Highlighting**: TreeSitter
- 📊 **Status Line**: lualine
- 🎨 **Color Scheme**: TokyoNight
- 💅 **Formatting**: CSharpier for C#

## Keybindings (Rider/VSCode Style)

## Customization

Edit configurations in:
- `lua/core/options.lua` - Editor options
- `lua/core/keymaps.lua` - Custom keybindings
- `lua/plugins/*.lua` - Individual plugin configs

## Useful Commands

- `:Lazy` - Manage plugins
- `:Mason` - Manage LSP servers/formatters
- `:checkhealth` - Check NeoVim setup
- `:LspInfo` - Show LSP status
- `:TSInstallInfo` - Show Treesitter parsers
