# NeoVim Quick Reference Cheatsheet

## Opening NeoVim
```powershell
nvim                    # Open NeoVim
nvim file.cs           # Open a specific file
nvim .                 # Open in current directory
```

## Essential Keys
- **Leader Key**: `Space`
- **Escape**: `Esc` or `Ctrl+[`

## Mode Switching
- `i` - Insert mode (before cursor)
- `a` - Insert mode (after cursor)
- `o` - Insert new line below
- `O` - Insert new line above
- `v` - Visual mode
- `V` - Visual line mode
- `Esc` - Back to Normal mode

## File Operations
| Key | Action |
|-----|--------|
| `<Space>w` | Save file |
| `<Space>q` | Quit |
| `:q!` | Quit without saving |
| `:wq` | Save and quit |

## Navigation
| Key | Action |
|-----|--------|
| `h j k l` | Left, Down, Up, Right |
| `w` | Next word |
| `b` | Previous word |
| `0` | Start of line |
| `$` | End of line |
| `gg` | Top of file |
| `G` | Bottom of file |
| `{line}G` | Go to line number |
| `Ctrl+d` | Half page down |
| `Ctrl+u` | Half page up |

## File Explorer
| Key | Action |
|-----|--------|
| `<Space>ee` | Toggle file tree |
| `<Space>ef` | Find current file in tree |
| `Enter` | Open file/folder |
| `a` | Create file |
| `d` | Delete file |
| `r` | Rename file |
| `x` | Cut file |
| `c` | Copy file |
| `p` | Paste file |

## Finding Files
| Key | Action |
|-----|--------|
| `<Space>ff` | Find files by name |
| `<Space>fg` | Search in files (grep) |
| `<Space>fb` | Switch between open files |
| `<Space>fr` | Recent files |

## Code Navigation (LSP)
| Key | Action |
|-----|--------|
| `gd` | Go to definition |
| `gD` | Go to declaration |
| `gi` | Go to implementation |
| `gr` | Find references |
| `K` | Show documentation |
| `<Space>ca` | Code actions |
| `<Space>rn` | Rename symbol |
| `[d` | Previous error/warning |
| `]d` | Next error/warning |
| `<Space>d` | Show error details |

## Editing
| Key | Action |
|-----|--------|
| `x` | Delete character |
| `dd` | Delete line |
| `yy` | Copy line |
| `p` | Paste after |
| `P` | Paste before |
| `u` | Undo |
| `Ctrl+r` | Redo |
| `ciw` | Change inner word |
| `ci"` | Change inside quotes |
| `>>` | Indent line |
| `<<` | Unindent line |

## Autocompletion
| Key | Action |
|-----|--------|
| `Ctrl+Space` | Show suggestions |
| `Ctrl+j` | Next suggestion |
| `Ctrl+k` | Previous suggestion |
| `Enter` | Accept suggestion |
| `Ctrl+e` | Close suggestions |

## Window Management
| Key | Action |
|-----|--------|
| `<Space>sv` | Split vertically |
| `<Space>sh` | Split horizontally |
| `Ctrl+h/j/k/l` | Move between splits |
| `<Space>sx` | Close split |

## Search
| Key | Action |
|-----|--------|
| `/text` | Search forward |
| `?text` | Search backward |
| `n` | Next match |
| `N` | Previous match |
| `<Space>nh` | Clear highlights |

## Quick Tips
1. Press `Space` and wait - Which-Key will show all available commands
2. Use `:checkhealth` to verify your setup
3. Use `:Mason` to manage LSP servers and formatters
4. Use `:Lazy` to manage plugins
5. In insert mode, LSP autocompletion appears automatically

## .NET Specific
- Open a `.csproj` file - OmniSharp will load automatically
- Save file (`<Space>w`) - CSharpier formats automatically
- Type `prop` + `Tab` - Snippet expands (when available)

## Getting Help
| Command | Description |
|---------|-------------|
| `:help {topic}` | Open help |
| `:Telescope help_tags` | Search help |
| `<Space>fh` | Fuzzy find help |

## First Time Checklist
- [ ] Open NeoVim: `nvim`
- [ ] Wait for plugins to install
- [ ] Run `:checkhealth` to verify setup
- [ ] Open a C# file to test OmniSharp
- [ ] Press `Space` to see keybinding hints

Happy coding! 🚀
