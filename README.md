# Minimal Neovim Config

A lightweight, fast, and minimal Neovim configuration focused on writing **Go**, **Python**, **Bash**, and **Lua** scripts. Built with the native `vim.pack` plugin manager—no heavy frameworks or bloat.

## Requirements

- **Neovim** (latest version with `vim.pack` support)
- **Git** (required for cloning plugins via `vim.pack`)
- **Nerd Font** (for icons in `oil.nvim`, `lualine`, and `blink.cmp`)
- **ripgrep (`rg`)** (for `fzf-lua` live grep)
- **C compiler** (`gcc` or `clang`) and `make` (for compiling `nvim-treesitter` parsers)
- **Language toolchains** (required by Mason / LSP servers):
  - `go` (for `gopls`)
  - `python3` / `node` & `npm` (for `pyright` and `bashls`)

## Features & Plugins

- **Plugin Management:** Native `vim.pack` with lockfile support (`nvim-pack-lock.json`)
- **LSP & Tooling:** Managed via `mason.nvim` and `mason-lspconfig.nvim` with dedicated configs for:
  - `gopls` (Go)
  - `pyright` (Python)
  - `bashls` (Bash)
  - `lua_ls` (Lua)
- **Autocompletion:** `blink.cmp` (`super-tab` preset) + `friendly-snippets`
- **Syntax Highlighting:** `nvim-treesitter`
- **Fuzzy Finder:** `fzf-lua`
- **File Explorer:** `oil.nvim` (floating window mode)
- **Statusline:** `lualine.nvim`
- **Theme:** `material.nvim` (`palenight`)
- **Clipboard (WSL only):** Custom clipboard provider (`WslClipboard`) using `clip.exe` and `powershell.exe` to share the clipboard with the Windows host. Guarded by `vim.fn.has("wsl") == 1`, so it is automatically skipped on native Linux.

## Keymaps

Leader key: `Space`

### General
| Keymap | Description |
| :--- | :--- |
| `<leader>w` | Save file |
| `<leader>q` | Quit |
| `<leader>Q` | Force quit |
| `<C-h/j/k/l>` | Navigate between windows |
| `-` | Open `oil.nvim` (float) |

### LSP & Diagnostics
| Keymap | Description |
| :--- | :--- |
| `gd` | Go to definition |
| `gr` | Go to references |
| `gi` | Go to implementation |
| `gt` | Go to type definition |
| `K` | Hover documentation |
| `<leader>rn` | Rename symbol |
| `<leader>ca` | Code action |
| `<leader>cf` | Format buffer |
| `<leader>cd` | Open line diagnostics |
| `[d` / `]d` | Previous / Next diagnostic |

### Fuzzy Finding (`fzf-lua`)
| Keymap | Description |
| :--- | :--- |
| `<leader>ff` | Find files |
| `<leader>fg` | Live grep |
| `<leader>fw` | Grep word under cursor |

## Installation

1. Back up your existing Neovim configuration if you have one:
   ```bash
   mv ~/.config/nvim ~/.config/nvim.bak
   ```
2. Clone this repository:
    ```bash
    git clone https://github.com/ikiruh/nvim-conf.git ~/.config/nvim
    ```
3. Launch Neovim:
    ```bash
    nvim
    ```
