require("configs.options")

-- Must be registered before vim.pack.add() so it also runs on first install
vim.api.nvim_create_autocmd("PackChanged", {
    group = vim.api.nvim_create_augroup("treesitter_update", { clear = true }),
    callback = function(ev)
        if ev.data.spec.name == "nvim-treesitter" and ev.data.kind == "update" then
            if not ev.data.active then
                vim.cmd.packadd("nvim-treesitter")
            end
            vim.cmd("TSUpdate")
        end
    end,
})

vim.pack.add({
    --  COLORSCHEMES --
    { src = "https://github.com/catppuccin/nvim" },
    { src = "https://github.com/gbprod/nord.nvim" },
    { src = "https://github.com/rose-pine/neovim" },
    { src = "https://github.com/folke/tokyonight.nvim" },
    { src = "https://github.com/oxfist/night-owl.nvim" },
    { src = "https://github.com/edeneast/nightfox.nvim" },
    { src = "https://github.com/rebelot/kanagawa.nvim" },
    -- LSP --
    { src = "https://github.com/neovim/nvim-lspconfig" },
    -- FORMATTER --
    { src = "https://github.com/stevearc/conform.nvim" },
    -- COMPLETIONS
    {
        src = "https://github.com/saghen/blink.cmp",
        version = vim.version.range("1.*"),
    },
    { src = "https://github.com/rafamadriz/friendly-snippets" },
    { src = "https://github.com/nvim-treesitter/nvim-treesitter" },
    -- EDITOR --
    { src = "https://github.com/stevearc/oil.nvim" },
    { src = "https://github.com/saghen/blink.indent" },
    { src = "https://github.com/j-hui/fidget.nvim" },
    { src = "https://github.com/nvim-mini/mini.nvim" },
    { src = "https://github.com/lewis6991/gitsigns.nvim" },
    { src = "https://github.com/folke/trouble.nvim" },
    { src = "https://github.com/akinsho/toggleterm.nvim" },
    { src = "https://github.com/Bekaboo/dropbar.nvim" },
    { src = "https://github.com/folke/snacks.nvim" },
    { src = "https://github.com/folke/todo-comments.nvim" },
    { src = "https://github.com/nvim-lua/plenary.nvim" },
    { src = "https://forge.barrettruth.com/barrettruth/live-server.nvim" },
    { src = "https://github.com/aserowy/tmux.nvim" },
    { src = "https://github.com/catgoose/nvim-colorizer.lua" },
    { src = "https://github.com/nvim-lualine/lualine.nvim" },
    { src = "https://github.com/folke/which-key.nvim" }
})

vim.cmd.colorscheme("rose-pine-main")

-- Icons: must be set up before the plugins that ask for nvim-web-devicons
require("mini.icons").setup()
MiniIcons.mock_nvim_web_devicons()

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

vim.g.live_server = {
    port = 8080,
    browser = true,
}

require("todo-comments").setup()
require("tokyonight").setup()
require("catppuccin").setup({
    transparent_background = false,
})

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

require("dropbar").setup()
require("gitsigns").setup({
    signs = {
        add = { text = "+" },
        change = { text = "~" },
        delete = { text = "_" },
        topdelete = { text = "-" },
        changedelete = { text = "+" },
    },
})

require("trouble").setup({})
require("toggleterm").setup({
    open_mapping = [[<c-\>]],
    direction = "float",
})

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

-- require("mini.statusline").setup()
require("mini.surround").setup()
require("mini.pairs").setup()
require("mini.bufremove").setup()
require("mini.animate").setup()

-- Only navigation is used; its keymaps live in configs/keymaps.lua
require("tmux").setup({
    copy_sync = { enable = false },
    navigation = { enable_default_keybindings = false },
    resize = { enable_default_keybindings = false },
    swap = { enable_default_keybindings = false },
})

local ts_parsers = {
    "lua",
    "html",
    "css",
    "javascript",
    "typescript",
    "python",
    "go",
    "rust",
    "dockerfile",
    "vim",
    "vimdoc",
    "json",
    "bash",
}

require("nvim-treesitter").install(ts_parsers)

local servers = {
    "lua_ls",
    "ts_ls",
    "html",
    "cssls",
    "rust_analyzer",
    "gopls",
    "pyright",
    "emmet_language_server",
    "jsonls",
    "docker_language_server",
    "tombi",
    "bashls",
    "yamlls",
}

vim.lsp.enable(servers)

require("conform").setup({
    formatters_by_ft = {
        lua = { "stylua" },
        python = { "ruff_format", "blue", stop_after_first = true },
        rust = { "rustfmt", lsp_format = "fallback" },
        go = { "gofumpt", lsp_format = "fallback" },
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

require("oil").setup({
    default_file_explorer = true,
    view_options = {
        show_hidden = true,
    },
    win_options = {
        winblend = 0,
    },
})

require("configs.autocmds")
require("configs.keymaps")
