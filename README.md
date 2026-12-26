# Neovim configuration

Uses `vim.pack` for plugins, with LSP, Treesitter, Conform and Snacks.

## Requirements

- Neovim 0.13
- `git` and `curl`
- [mise](https://mise.jdx.dev)
- Node.js and `pip`
- A C compiler (for the Treesitter parsers)
- A [Nerd Font](https://www.nerdfonts.com) (for the icons)
- `wl-clipboard` (Wayland) or `xclip`/`xsel` (X11) for the clipboard

## Installation

```bash
git clone git@github.com:Iredz/nvim.git ~/.config/nvim
cd ~/.config/nvim
./install_lsps.sh
nvim
```

On first start, `vim.pack` asks for confirmation before installing the plugins.

## Structure

| Path | Contents |
|---|---|
| `init.lua` | Load order |
| `lua/plugins/` | Plugin list and plugin configuration |
| `lua/configs/` | Options, keymaps and autocommands |
| `lsp/` | Custom LSP server settings |
| `nvim-pack-lock.json` | Plugin versions |

## Usage

`<leader>` is the space bar. Press it and which-key shows the available keymaps.

| Keymap | Action |
|---|---|
| `<leader><space>` | Find files |
| `<leader>sr` | Recent files |
| `<leader>e` | File explorer (Oil) |
| `<leader>ff` | Format |
| `<leader>lg` | LazyGit |
| `<leader>ks` | Start a local web server (`<leader>k` lists the rest) |
| `<leader>sC` | Choose the colorscheme (remembered) |
| `<leader>vu` | Update plugins |
