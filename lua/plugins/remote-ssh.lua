return {
    {
        "inhesrom/remote-ssh.nvim",
        branch = "master",
        lazy = false,
        dependencies = {
            "inhesrom/telescope-remote-buffer",
            "nvim-telescope/telescope.nvim",
            "nvim-lua/plenary.nvim",
            "neovim/nvim-lspconfig",
        },
        keys = {
            { "<leader>rc", ":RemoteSession ", desc = "Remote Connect" },
            { "<leader>rs", "<cmd>RemoteSessionPicker<cr>", desc = "Remote Sessions" },
            { "<leader>rd", "<cmd>RemoteSessionClose<cr>", desc = "Remote Disconnect" },
            { "<leader>rm", "<cmd>RemoteSessionMinimize<cr>", desc = "Remote Minimize" },
            { "<leader>re", ":RemoteTreeBrowser ", desc = "Remote Explorer" },
            { "<leader>rf", ":RemoteOpen ", desc = "Remote Open File" },
            { "<leader>rg", "<cmd>RemoteGrep<cr>", desc = "Remote Grep" },
            { "<leader>rt", "<cmd>RemoteTerminalToggle<cr>", desc = "Remote Terminal" },
            { "<leader>rn", "<cmd>RemoteTerminalNew<cr>", desc = "Remote New Terminal" },
            { "<leader>rh", "<cmd>RemoteHistory<cr>", desc = "Remote History" },
            { "<leader>rl", "<cmd>RemoteTui lazygit<cr>", desc = "Remote LazyGit" },
            { "<leader>rr", "<cmd>RemoteRefresh<cr>", desc = "Remote Refresh" },
        },
        config = function()
            require("telescope-remote-buffer").setup()
            require("remote-ssh").setup({
                filetype_to_server = {
                    c = "clangd",
                    cpp = "clangd",
                },
                -- async_write_opts = {
                --   autosave = false,
                -- },
            })
        end,
    },
}
