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
    "c",
}

local ts = require("nvim-treesitter")

ts.install(ts_parsers)

local function activate(buf, lang)
  if not vim.api.nvim_buf_is_valid(buf) then return end
  if not vim.treesitter.language.add(lang) then return end

  vim.treesitter.start(buf, lang)

  -- Indentación con treesitter (experimental), solo si el lenguaje la soporta
  if vim.treesitter.query.get(lang, "indents") then
    vim.bo[buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
  end
end

vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("ts_auto_install", { clear = true }),
  callback = function(args)
    local buf = args.buf
    local lang = vim.treesitter.language.get_lang(args.match)
    if not lang then return end

    if vim.treesitter.language.add(lang) then
      activate(buf, lang)
    elseif vim.tbl_contains(ts.get_available(), lang) then
      ts.install(lang):await(vim.schedule_wrap(function()
        activate(buf, lang)
      end))
    end
  end,
})
