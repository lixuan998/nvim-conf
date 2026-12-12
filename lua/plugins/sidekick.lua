return {
    {
        "folke/sidekick.nvim",
        opts = {
            nes = {
                enabled = false, -- 不使用 Copilot NES
            },
            copilot = {
                status = {
                    enabled = false,
                    level = vim.log.levels.OFF,
                },
            },
        },
        keys = {
            {
                "<leader>aa",
                function()
                    require("sidekick.cli").toggle({
                        name = "codex",
                        focus = true,
                    })
                end,
                desc = "Toggle Codex",
            },
        },
    },
}
