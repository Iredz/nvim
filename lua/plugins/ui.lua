require("colorizer").setup({
    options = { parsers = { css = true } },
})

require('lualine').setup({
    sections = {
        lualine_x = {
            {
                function()
                    local msg = 'No LSP'
                    local clients = vim.lsp.get_clients({ bufnr = 0 })
                    if #clients == 0 then
                        return msg
                    end
                    msg = clients[1].name
                    return msg
                end,
                icon = '',
                -- color = { fg = '#B4Befe', gui = 'bold' },
                color = { gui = 'bold' },
            },
        },
    },
})

require("dropbar").setup()

require("fidget").setup({
    notification = {
        override_vim_notify = true,
        window = {
            winblend = 0,
            border = "solid",
        },
    },
    progress = {
        display = {
            done_icon = "✓", -- Icon shown when LSP task finishes
        },
    },
})

require("mini.animate").setup()
