-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
vim.keymap.set("n", "<leader>qD", function()
    local p = require("persistence")
    local session = p.current()

    p.stop()

    if vim.fn.delete(session) == 0 then
        vim.notify("Session deleted: " .. session)
    else
        vim.notify("Session not found: " .. session, vim.log.levels.WARN)
    end
end, { desc = "Delete Current Session" })

-- 连续按两次 Ctrl+\ 退出 Terminal 模式
vim.keymap.set("t", [[<C-\><C-\>]], [[<C-\><C-n>]], {
    desc = "Exit Terminal Mode",
    silent = true,
})

-- Resize windows with Ctrl + Shift + hjkl
for dir, key in pairs({ Left = "h", Down = "j", Up = "k", Right = "l" }) do
    local old = "<C-" .. dir .. ">"
    local new = "<C-S-" .. key .. ">"
    local mapping = vim.fn.maparg(old, "n", false, true)

    if not vim.tbl_isempty(mapping) then
        vim.keymap.set("n", new, mapping.rhs, { desc = mapping.desc })
        vim.keymap.del("n", old)
    end
end
