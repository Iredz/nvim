require("conform").setup({
    formatters = {
        stylua = {
            -- 2 spaces (stylua defaults to tabs), unless the project has its own style file
            prepend_args = function(_, ctx)
                if vim.fs.root(ctx.dirname, { "stylua.toml", ".stylua.toml", ".editorconfig" }) then
                    return {}
                end
                return { "--indent-type", "Spaces", "--indent-width", "2" }
            end,
        },
    },
    formatters_by_ft = {
        lua = { "stylua" },
        c = { "clang-format" },
        python = { "ruff_format", "blue", stop_after_first = true },
        rust = { "rustfmt", lsp_format = "fallback" },
        go = { "goimports", "gofumpt", lsp_format = "fallback" },
        javascript = { "prettierd", "prettier", stop_after_first = true },
        javascriptreact = { "prettierd", "prettier", stop_after_first = true },
        typescript = { "prettierd", "prettier", stop_after_first = true },
        typescriptreact = { "prettierd", "prettier", stop_after_first = true },
        html = { "prettierd", "prettier", stop_after_first = true },
        css = { "prettierd", "prettier", stop_after_first = true },
        json = { "prettierd", "prettier", stop_after_first = true },
        dockerfile = { "dockerfmt" },
        sh = { "beautysh" },
        bash = { "beautysh" },
    },
})
