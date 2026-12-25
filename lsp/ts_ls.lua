-- typescript-language-server can't see pnpm's global packages, so point it to the global TypeScript.
-- It is only a fallback: a project's own TypeScript still takes precedence.
local pnpm_home = vim.env.PNPM_HOME or vim.fn.expand("~/.local/share/pnpm")
local tsserver = vim.fn.glob(pnpm_home .. "/global/*/*/node_modules/typescript/lib/tsserver.js", true, true)[1]

---@type vim.lsp.Config
return {
    init_options = {
        tsserver = { fallbackPath = tsserver },
    },
}
