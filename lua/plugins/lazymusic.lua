local dir = vim.fn.expand("~/.local/share/lazymusic/nvim")
local cmd = vim.fn.expand("~/.local/bin/lazymusic")
if vim.fn.executable(cmd) == 0 then
    cmd = vim.fn.exepath("lazymusic")
end
if vim.fn.isdirectory(dir) == 0 or cmd == "" then
    return {}
end

return {
    {
        name = "lazymusic",
        dir = dir,
        main = "lazymusic",
        cmd = { "LazyMusic", "LazyMusicHide" },
        keys = {
            {
                "<leader>MM",
                function()
                    require("lazymusic").open()
                end,
                desc = "Open lazymusic",
            },
        },
        opts = { cmd = cmd },
    },
}
