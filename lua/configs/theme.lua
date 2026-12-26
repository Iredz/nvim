-- Remembers the colorsche
local M = {}

local default = "nightfox"
local file = vim.fn.stdpath("state") .. "/colorscheme"

function M.load()
    local ok, lines = pcall(vim.fn.readfile, file)
    local name = ok and lines[1] or default
    -- Fall back if the saved theme was uninstalled
    if not pcall(vim.cmd.colorscheme, name) then
        vim.cmd.colorscheme(default)
    end
end

-- Theme picker with live preview; only the confirmed theme is saved
function M.pick()
    Snacks.picker.colorschemes({
        confirm = function(picker, item)
            if not item then
                return picker:close()
            end
            -- Stops the picker from restoring the previous theme on close
            picker.preview.state.colorscheme = nil
            picker:close()
            vim.schedule(function()
                vim.cmd.colorscheme(item.text)
                vim.fn.mkdir(vim.fn.stdpath("state"), "p")
                vim.fn.writefile({ item.text }, file)
            end)
        end,
    })
end

return M
