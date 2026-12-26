-- Automatically clear search highlights after exiting search
vim.api.nvim_create_autocmd("CmdlineLeave", {
  group = vim.api.nvim_create_augroup("clear_search_highlight", { clear = true }),
  callback = function()
    local cmd = vim.fn.getcmdtype()
    if cmd == "/" or cmd == "?" then
      vim.opt.hlsearch = false
    end
  end,
})

-- Re-enable highlighting when you start a new search
vim.api.nvim_create_autocmd("CmdlineEnter", {
  group = "clear_search_highlight",
  callback = function()
    local cmd = vim.fn.getcmdtype()
    if cmd == "/" or cmd == "?" then
      vim.opt.hlsearch = true
    end
  end,
})

-- Highlight on yank
vim.api.nvim_create_autocmd("TextYankPost", {
  desc = "Highlight when searching (yanking) text",
  group = vim.api.nvim_create_augroup("highlight_yank", { clear = true }),
  callback = function()
    vim.hl.hl_op({
      higroup = "IncSearch",
      timeout = 150,
    })
  end,
})

-- Help Window splits to the right
vim.api.nvim_create_autocmd("FileType", {
  pattern = "help",
  command = "wincmd L"
})


-- Treesitter highlighting (pcall: not every filetype has a parser)
vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("treesitter_highlight", { clear = true }),
  callback = function()
    pcall(vim.treesitter.start)
  end,
})

-- 2-space indentation for web files (a project's .editorconfig takes precedence)
vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("web_indent", { clear = true }),
  pattern = { "javascript", "javascriptreact", "typescript", "typescriptreact", "html", "css", "json" },
  callback = function(ev)
    local ec = vim.b[ev.buf].editorconfig or {}
    if ec.indent_size or ec.tab_width or ec.indent_style then
      return
    end
    vim.bo[ev.buf].tabstop = 2
    vim.bo[ev.buf].shiftwidth = 2
    vim.bo[ev.buf].softtabstop = 2
  end,
})
