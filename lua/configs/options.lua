vim.g.mapleader = " "
vim.g.maplocalleader = " "
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1
vim.o.number = true
vim.o.relativenumber = true
vim.o.signcolumn = "yes"
vim.o.winborder = "rounded"
vim.opt.cursorline = true
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.o.splitright = true -- vertical splits open to the right
vim.o.splitbelow = true -- horizontal splits open below
vim.o.confirm = true -- ask to save instead of failing on quit
vim.opt.colorcolumn = "120"
vim.opt.swapfile = false
vim.opt.undofile = true
vim.opt.clipboard = "unnamedplus"
vim.opt.termguicolors = true
vim.opt.scrolloff = 8
vim.opt.mouse = 'a'
vim.opt.linebreak = true
vim.o.breakindent = true -- wrapped lines keep their indentation
vim.o.inccommand = "split" -- live preview of :s, including off-screen matches
vim.o.updatetime = 250
vim.o.timeoutlen = 400 -- which-key shows up sooner
-- Treesitter folding, everything open by default
vim.o.foldmethod = "expr"
vim.o.foldexpr = "v:lua.vim.treesitter.foldexpr()"
vim.o.foldlevelstart = 99
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.list = true
vim.opt.listchars = {
    -- tab = '»' ,
    trail = '·',
    nbsp = '␣'
}
vim.opt.laststatus = 3
vim.opt.cmdheight = 1
vim.opt.showmode = false
vim.diagnostic.config({
    severity_sort = true, -- Sort by severity
    virtual_text = {
        prefix = '●', -- Change the prefix (e.g., '●', '■', 'x')
        spacing = 4, -- Add spacing between code and virtual text
    },
})
