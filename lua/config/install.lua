local M = {}

function M.verify()
    assert(vim.v.errmsg == "", vim.v.errmsg)
    local plugins = require("lazy.core.config").plugins
    assert(plugins.LazyVim and package.loaded["lazyvim.config"], "LazyVim failed to load")
    local path = vim.fn.stdpath("config") .. "/lazy-lock.json"
    local pins = vim.json.decode(table.concat(vim.fn.readfile(path), "\n"))
    for name, pin in pairs(pins) do
        local plugin = plugins[name]
        if plugin or name ~= "codex-complete.nvim" or vim.fn.executable("codex") == 1 then
            assert(plugin and plugin._.installed, "Missing plugin: " .. name)
            local info = require("lazy.manage.git").info(plugin.dir)
            assert(info and info.commit == pin.commit, "Version mismatch: " .. name)
        end
    end
end

return M
