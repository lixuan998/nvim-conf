return {
    {
        "folke/snacks.nvim",
        opts = {
            terminal = {
                shell = vim.fn.executable("zsh") == 1 and vim.fn.exepath("zsh") or vim.o.shell,
            },
        },
    },
}
