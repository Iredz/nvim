require("colorizer").setup({
    options = { parsers = { css = true } },
})

-- Statusline: side stripe in the mode color (colors from rose-pine)
local colors = {
    text = "#e0def4",
    muted = "#908caa",
    surface = "#26233a",
    rose = "#ebbcba",
    foam = "#9ccfd8",
    iris = "#c4a7e7",
    gold = "#f6c177",
    love = "#eb6f92",
    pine = "#31748f",
}

local mode_colors = {
    n = colors.rose,
    i = colors.foam,
    v = colors.iris,
    V = colors.iris,
    ["\22"] = colors.iris, -- visual block
    R = colors.pine,
    c = colors.love,
    t = colors.gold,
}

local function mode_color()
    return { fg = mode_colors[vim.fn.mode()] or colors.rose, gui = "bold" }
end

local section = { fg = colors.text, bg = colors.surface }
local theme = {}
for _, mode in ipairs({ "normal", "insert", "visual", "replace", "command", "terminal", "inactive" }) do
    theme[mode] = { a = section, b = section, c = section, x = section, y = section, z = section }
end

require("lualine").setup({
    options = {
        theme = theme,
        component_separators = "",
        section_separators = "",
    },
    sections = {
        lualine_a = {
            { function() return "▊" end, color = mode_color, padding = { left = 0, right = 1 } },
            {
                "mode",
                color = mode_color,
                fmt = function(mode)
                    return mode:sub(1, 1)
                end,
            },
        },
        lualine_b = {
            "branch",
            "diff",
        },
        lualine_c = {
            { "filename", path = 1 },
            "diagnostics",
        },
        lualine_x = {
            {
                function()
                    local clients = vim.lsp.get_clients({ bufnr = 0 })
                    return clients[1] and clients[1].name or "No LSP"
                end,
                icon = "",
                color = { fg = colors.muted, gui = "bold" },
            },
            { "filetype", colored = false, color = { fg = colors.iris } },
        },
        lualine_y = { "progress" },
        lualine_z = { "location" },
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
