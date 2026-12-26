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
    { src = "https://github.com/akinsho/bufferline.nvim" },
    { src = "https://github.com/goolord/alpha-nvim" },
    { src = "https://github.com/folke/which-key.nvim" }
})

-- Theme and icons go here because every module in this folder may depend on them
require("configs.theme").load()

-- Icons: must be set up before the plugins that ask for nvim-web-devicons
require("mini.icons").setup()
MiniIcons.mock_nvim_web_devicons()
