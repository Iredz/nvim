#!/bin/bash


curl -fsSL https://get.pnpm.io | sh -
source ~/.bashrc
mise use -g lua-language-server@latest rust@latest go@latest
rustup component add rust-analyzer
cargo install stylua --features lua54

pnpm i -g typescript@5 typescript-language-server pyright bash-language-server vscode-langservers-extracted @olrtg/emmet-language-server @fsouza/prettierd tombi yaml-language-server@1.25.0
pnpm add --save-dev --save-exact prettier@3.9.6
pnpm install -g tree-sitter-cli


go install mvdan.cc/gofumpt@latest
go install github.com/reteps/dockerfmt@latest
go install golang.org/x/tools/gopls@latest
go install github.com/docker/docker-language-server/cmd/docker-language-server@latest

pip install beautysh blue ruff
