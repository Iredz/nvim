#!/bin/bash
# Instala los servidores LSP, formateadores y herramientas que usa esta configuración.
# Requisitos: ver README.md
set -eo pipefail

for cmd in curl mise node pip; do
    command -v "$cmd" >/dev/null || { echo "Falta '$cmd' (ver README.md)" >&2; exit 1; }
done

# pnpm
export PNPM_HOME="${PNPM_HOME:-$HOME/.local/share/pnpm}"
export PATH="$PNPM_HOME/bin:$PNPM_HOME:$PATH"
command -v pnpm >/dev/null || curl -fsSL https://get.pnpm.io/install.sh | sh -

# Lenguajes y herramientas
mise use -g lua-language-server@latest rust@latest go@latest tmux@latest ripgrep@latest fd@latest lazygit@latest
eval "$(mise env -s bash)"
export PATH="$HOME/.cargo/bin:$PATH"

# Rust
rustup component add rust-analyzer rustfmt
cargo install stylua --features lua54

# Node (typescript y yaml-language-server van fijados: versiones más nuevas fallan)
pnpm add -g typescript@5 typescript-language-server pyright bash-language-server vscode-langservers-extracted \
    @olrtg/emmet-language-server @fsouza/prettierd tombi yaml-language-server@1.25.0
pnpm add -g prettier@3.9.6
pnpm add -g tree-sitter-cli

# Go
go install mvdan.cc/gofumpt@latest
go install golang.org/x/tools/cmd/goimports@latest
go install github.com/reteps/dockerfmt@latest
go install golang.org/x/tools/gopls@latest
go install github.com/docker/docker-language-server/cmd/docker-language-server@latest

# Python
pip install --user beautysh blue ruff
