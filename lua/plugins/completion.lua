require("blink-cmp").setup({
    fuzzy = { implementation = "prefer_rust_with_warning" },
    completion = {
        documentation = {
            auto_show = true,
            auto_show_delay_ms = 500, -- Delay before showing
        },
        ghost_text = {
            enabled = false, -- Show completion as ghost text
        },
    },
    sources = {
        providers = {
            snippets = {
                opts = {
                    friendly_snippets = true,
                    extended_filetypes = {
                        markdown = { "jekyll" },
                        sh = { "shelldoc" },
                        php = { "phpdoc" },
                        cpp = { "unreal" },
                    },
                },
            },
        },
    },
})
