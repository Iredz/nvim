require("configs.options")
require("plugins") -- installs the plugins

-- Load every other file in lua/plugins/, in alphabetical order
local modules = {}
for name, type in vim.fs.dir(vim.fn.stdpath("config") .. "/lua/plugins") do
    local module = name:match("^(.+)%.lua$")
    if type ~= "directory" and module and module ~= "init" then
        table.insert(modules, module)
    end
end
table.sort(modules)

for _, module in ipairs(modules) do
    require("plugins." .. module)
end

require("configs.autocmds")
require("configs.keymaps")
