local map = vim.keymap.set
-- Navigation
local tmux = require("tmux")
map("n", "<C-h>", tmux.move_left, { desc = "Go to left window/pane" })
map("n", "<C-j>", tmux.move_bottom, { desc = "Go to lower window/pane" })
map("n", "<C-k>", tmux.move_top, { desc = "Go to upper window/pane" })
map("n", "<C-l>", tmux.move_right, { desc = "Go to right window/pane" })

-- Buffers
map("n", "<S-h>", ":bp<CR>", { desc = "Switch to previous buffer" })
map("n", "<S-l>", ":bn<CR>", { desc = "Switch to next buffer" })
map('n', '<leader>bd', function()
    local bd = require("mini.bufremove").delete
    if vim.bo.modified then
        local choice = vim.fn.confirm(("Save changes to %q?"):format(vim.fn.bufname()), "&Yes\n&No\n&Cancel")
        if choice == 1 then -- Yes
            vim.cmd.write()
            bd(0, false)
        elseif choice == 2 then -- No
            bd(0, true)
        end
    else
        bd(0, false)
    end
end, { desc = "Delete Buffer" })

-- Force delete current buffer (ignore changes)
vim.keymap.set('n', '<Leader>bD', function()
    require("mini.bufremove").delete(0, true)
end, { desc = "Delete Buffer (Force)" })

-- Format
map("n", "<leader>ff", function()
    require("conform").format({ lsp_format = "fallback" })
end, { desc = "Buffer Format" })

-- Snacks
map("n", "<leader>sf", function()
    Snacks.picker.files()
end, { desc = "Search files" })

map("n", "<leader>sr", function()
    Snacks.picker.recent()
end, { desc = "Search recent files" })

map("n", "<leader><space>", function()
    Snacks.picker.smart()
end, { desc = "Smart search files" })

map("n", "<leader>sh", function()
    Snacks.picker.help()
end, { desc = "Search help" })

map("n", "<leader>sg", function()
    Snacks.picker.grep_buffers()
end, { desc = "Search grep in buffers" })

map("n", "<leader>sG", function()
    Snacks.picker.grep()
end, { desc = "Search grep" })

map("n", "<leader>sb", function()
    Snacks.picker.buffers()
end, { desc = "Search buffers" })

map("n", "<leader>sc", function ()
    Snacks.picker.files({ cwd = vim.fn.stdpath("config") })
end, { desc = "Find Config Files" })


map("n", "<leader>sd", function ()
    Snacks.picker.diagnostics_buffer()
end, { desc = "Search diagnostics in current buffer"})

map("n", "<leader>sD", function ()
    Snacks.picker.diagnostics()
end, { desc = "Search diagnostics"})

-- Trouble
map("n", "<leader>q", "<CMD>Trouble diagnostics toggle<CR>", { desc = 'Toggle trouble diagnostics' })

-- Todo Comments
map("n", "<leader>st", function()
    Snacks.picker.todo_comments()
end, { desc = "Search todo comments" })

map("n", "<leader>sT", function()
    Snacks.picker.todo_comments({ keywords = { "TODO", "FIX", "FIXME" } })
end, { desc = "Search todo comments" })

-- Oil
local bufremove = require("mini.bufremove")
map("n", "<leader>e", function()
    if vim.bo.filetype == "oil" then
        bufremove.delete(0, false)
    else
        require("oil").open()
    end
end, { desc = "Toggle Oil" })

-- LSP
map("n", "<leader>ca", function()
    vim.lsp.buf.code_action()
end, { desc = "Code Action" })

map("n", "<leader>rn", function()
    vim.lsp.buf.rename()
end, { desc = "Rename references" })

map('n', '<leader>th', function()
    vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled())
end, { desc = "Toggle Inlay Hints" })

map('n', "<leader>li", function()
    vim.lsp.buf.implementation()
end, { desc = "LSP Implementation" })

-- Lazygit
map('n', '<leader>lg', function()
    Snacks.lazygit()
end, { desc = 'Toggle Lazygit' })


-- VIM PACK UPDATE
map('n', '<leader>vu', function()
    vim.pack.update()
end, { desc = 'Update installed plugins' })

-- Which-key
local wk = require("which-key")
wk.setup({})

wk.add({
    { "<leader>b", group = "Buffers" },
    { "<leader>c", group = "Code" },
    { "<leader>f", group = "Format" },
    { "<leader>h", group = "Git hunks", mode = { "n", "v" } },
    { "<leader>k", group = "KiteHost" },
    { "<leader>l", group = "LSP / LazyGit" },
    { "<leader>r", group = "Rename" },
    { "<leader>s", group = "Search" },
    { "<leader>t", group = "Toggle" },
    { "<leader>v", group = "Vim Pack" },
})

map("n", "<leader>?", function()
    wk.show({ global = false })
end, { desc = "Buffer Local Keymaps" })

-- Gitsigns
local gitsigns = require("gitsigns")

-- In diff mode keep the native ]c / [c motions
map("n", "]c", function()
    if vim.wo.diff then
        vim.cmd.normal({ "]c", bang = true })
    else
        gitsigns.nav_hunk("next")
    end
end, { desc = "Next git hunk" })

map("n", "[c", function()
    if vim.wo.diff then
        vim.cmd.normal({ "[c", bang = true })
    else
        gitsigns.nav_hunk("prev")
    end
end, { desc = "Previous git hunk" })

map("n", "<leader>hp", gitsigns.preview_hunk, { desc = "Preview hunk" })
map("n", "<leader>hr", gitsigns.reset_hunk, { desc = "Reset hunk" })
map("v", "<leader>hr", function()
    gitsigns.reset_hunk({ vim.fn.line("."), vim.fn.line("v") })
end, { desc = "Reset selected lines" })
map("n", "<leader>hs", gitsigns.stage_hunk, { desc = "Stage/unstage hunk" })
map("n", "<leader>hb", function()
    gitsigns.blame_line({ full = true })
end, { desc = "Blame line" })
map("n", "<leader>hB", gitsigns.blame, { desc = "Blame buffer" })

-- Colorscheme picker
map("n", "<leader>sC", require("configs.theme").pick, { desc = "Choose colorscheme" })

-- KiteHost
map("n", "<leader>ks", "<cmd>KiteHost start<cr>", { desc = "Start server" })
map("n", "<leader>ko", "<cmd>KiteHost open<cr>", { desc = "Open in browser" })
map("n", "<leader>kr", "<cmd>KiteHost reload<cr>", { desc = "Reload browser" })
map("n", "<leader>kt", "<cmd>KiteHost toggle-live<cr>", { desc = "Toggle live reload" })
map("n", "<leader>ki", "<cmd>KiteHost status<cr>", { desc = "Server status" })
map("n", "<leader>kS", "<cmd>KiteHost stop<cr>", { desc = "Stop a server" })
map("n", "<leader>kA", "<cmd>KiteHost stop-all<cr>", { desc = "Stop all servers" })
