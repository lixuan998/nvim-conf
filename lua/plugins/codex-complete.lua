return {
    {
        "joegoggin/codex-complete.nvim",
        cond = vim.fn.executable("codex") == 1,
        main = "codex_complete",
        lazy = false,
        opts = {
            enabled = true,
            auto_trigger = true,
            debounce_ms = 500,

            keymaps = {
                accept = "<M-;>",
                trigger = "<M-s>",
                comment_trigger = false,
                toggle = "<leader>aT",
                select_model = false,
                select_effort = false,
            },
        },
    },
}
