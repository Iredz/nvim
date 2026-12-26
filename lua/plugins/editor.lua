vim.g.live_server = {
    port = 8080,
    browser = true,
}

require("todo-comments").setup()

require("snacks").setup({
    lazygit = {
        configure = true,
    },
    picker = {
        enabled = true,
        ui_select = true,
        previewers = {
            diff = {
                style = "fancy",
            },
        },
        preset = "ivy",
    },
})

require("trouble").setup({})
require("toggleterm").setup({
    open_mapping = [[<c-\>]],
    direction = "float",
})

require("mini.surround").setup()
require("mini.pairs").setup()
require("mini.bufremove").setup()

-- Only navigation is used; its keymaps live in configs/keymaps.lua
require("tmux").setup({
    copy_sync = { enable = false },
    navigation = { enable_default_keybindings = false },
    resize = { enable_default_keybindings = false },
    swap = { enable_default_keybindings = false },
})

require("oil").setup({
    default_file_explorer = true,
    view_options = {
        show_hidden = true,
    },
    win_options = {
        winblend = 0,
    },
})
