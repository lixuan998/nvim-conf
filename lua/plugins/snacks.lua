return {
    {
        "folke/snacks.nvim",
        opts = {
            picker = {
                win = {
                    input = {
                        keys = {
                            ["<C-j>"] = { "history_forward", mode = { "i", "n" } },
                            ["<C-k>"] = { "history_back", mode = { "i", "n" } },
                        },
                    },
                },
            },
        },
    },
}
