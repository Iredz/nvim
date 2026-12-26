require("colorizer").setup({
    options = { parsers = { css = true } },
})

-- Statusline: side stripe in the mode color, following the active colorscheme
local mode_names = {
    n = "normal",
    i = "insert",
    v = "visual",
    V = "visual",
    ["\22"] = "visual", -- visual block
    R = "replace",
    c = "command",
    t = "terminal",
}
local mode_colors = {}

-- lualine calls this again on every ColorScheme change
local function theme()
    local auto = require("lualine.utils.loader").load_theme("auto")
    local base = auto.normal.c or auto.normal.a
    local section = { fg = base.fg, bg = base.bg }
    local result = {}
    for _, mode in ipairs({ "normal", "insert", "visual", "replace", "command", "terminal", "inactive" }) do
        local a = (auto[mode] or auto.normal).a or auto.normal.a
        mode_colors[mode] = a.bg
        result[mode] = { a = section, b = section, c = section, x = section, y = section, z = section }
    end
    return result
end

local function mode_color()
    return { fg = mode_colors[mode_names[vim.fn.mode()] or "normal"], gui = "bold" }
end

-- Takes the text color from a highlight group of the active colorscheme
local function fg_of(group, gui)
    return function()
        local fg = vim.api.nvim_get_hl(0, { name = group, link = false }).fg
        return { fg = fg and string.format("#%06x", fg), gui = gui }
    end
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
                color = fg_of("Comment", "bold"),
            },
            { "filetype", colored = false, color = fg_of("Function") },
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

-- Buffer tabs with LSP diagnostic indicators (colors follow the colorscheme)
local function close_buffer(bufnr)
    require("mini.bufremove").delete(bufnr, false)
end

require("bufferline").setup({
    options = {
        diagnostics = "nvim_lsp",
        diagnostics_indicator = function(_, _, counts)
            local icons = { error = "󰅚 ", warning = "󰀪 ", info = "󰋽 ", hint = "󰌶 " }
            local result = {}
            for _, level in ipairs({ "error", "warning", "info", "hint" }) do
                if counts[level] then
                    table.insert(result, icons[level] .. counts[level])
                end
            end
            return " " .. table.concat(result, " ")
        end,
        close_command = close_buffer,
        right_mouse_command = close_buffer,
    },
})

-- Start screen (alpha with its "dashboard" theme)
local dashboard = require("alpha.themes.dashboard")

dashboard.section.header.val = {
    "███╗   ██╗███████╗ ██████╗ ██╗   ██╗██╗███╗   ███╗",
    "████╗  ██║██╔════╝██╔═══██╗██║   ██║██║████╗ ████║",
    "██╔██╗ ██║█████╗  ██║   ██║██║   ██║██║██╔████╔██║",
    "██║╚██╗██║██╔══╝  ██║   ██║╚██╗ ██╔╝██║██║╚██╔╝██║",
    "██║ ╚████║███████╗╚██████╔╝ ╚████╔╝ ██║██║ ╚═╝ ██║",
    "╚═╝  ╚═══╝╚══════╝ ╚═════╝   ╚═══╝  ╚═╝╚═╝     ╚═╝",
}

dashboard.section.buttons.val = {
    dashboard.button("n", "󰝒  New file", "<cmd>enew<cr>"),
    dashboard.button("f", "󰱼  Find file", "<cmd>lua Snacks.picker.files()<cr>"),
    dashboard.button("r", "󰄉  Recent files", "<cmd>lua Snacks.picker.recent()<cr>"),
    dashboard.button("g", "󰊄  Search text", "<cmd>lua Snacks.picker.grep()<cr>"),
    dashboard.button("c", "󰒓  Config", "<cmd>lua Snacks.picker.files({ cwd = vim.fn.stdpath('config') })<cr>"),
    dashboard.button("t", "󰏘  Colorscheme", "<cmd>lua require('configs.theme').pick()<cr>"),
    dashboard.button("u", "󰚰  Update plugins", "<cmd>lua vim.pack.update()<cr>"),
    dashboard.button("q", "󰅚  Quit", "<cmd>qa<cr>"),
}

-- Hide the statusline and buffer tabs on the start screen
local bars = vim.api.nvim_create_augroup("alpha_bars", { clear = true })
vim.api.nvim_create_autocmd("User", {
    group = bars,
    pattern = "AlphaReady",
    callback = function()
        local laststatus, showtabline = vim.o.laststatus, vim.o.showtabline
        vim.o.laststatus, vim.o.showtabline = 0, 0
        vim.api.nvim_create_autocmd("User", {
            group = bars,
            pattern = "AlphaClosed",
            once = true,
            callback = function()
                vim.o.laststatus, vim.o.showtabline = laststatus, showtabline
            end,
        })
    end,
})

require("alpha").setup(dashboard.config)
