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
