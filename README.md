# Configuración de Neovim

Usa `vim.pack` para los plugins, con LSP, Treesitter, Conform y Snacks.

## Requisitos

- Neovim 0.13
- `git` y `curl`
- [mise](https://mise.jdx.dev)
- Node.js y `pip`
- Un compilador de C (para los parsers de Treesitter)
- Una [Nerd Font](https://www.nerdfonts.com) (para los iconos)
- `wl-clipboard` (Wayland) o `xclip`/`xsel` (X11) para el portapapeles

## Instalación

```bash
git clone git@github.com:Iredz/nvim.git ~/.config/nvim
cd ~/.config/nvim
./install_lsps.sh
nvim
```

En el primer arranque, `vim.pack` pide confirmación para instalar los plugins.

## Estructura

| Ruta | Contenido |
|---|---|
| `init.lua` | Orden de carga |
| `lua/plugins/` | Lista de plugins y su configuración |
| `lua/configs/` | Opciones, atajos y autocomandos |
| `lsp/` | Ajustes propios de servidores LSP |
| `nvim-pack-lock.json` | Versiones de los plugins |

## Uso

`<leader>` es la barra espaciadora. Al pulsarla, which-key muestra los atajos.

| Atajo | Acción |
|---|---|
| `<leader><space>` | Buscar archivos |
| `<leader>e` | Explorador de archivos (Oil) |
| `<leader>ff` | Formatear |
| `<leader>lg` | LazyGit |
| `<leader>vu` | Actualizar plugins |
