return {
    {
        "neovim/nvim-lspconfig",
        opts = function(_, opts)
            local clangd = opts.servers.clangd
            local cmd = vim.deepcopy(clangd.cmd or { "clangd" })
            for i, arg in ipairs(cmd) do
                if arg == "--function-arg-placeholders" then
                    cmd[i] = "--function-arg-placeholders=true"
                end
            end
            -- Let clangd discover the ARM GCC target and standard header paths.
            local drivers = {}
            for _, name in ipairs({ "arm-none-eabi-gcc", "arm-none-eabi-g++" }) do
                local path = vim.fn.exepath(name)
                if path ~= "" then
                    table.insert(drivers, path)
                end
            end
            if #drivers > 0 then
                table.insert(cmd, "--query-driver=" .. table.concat(drivers, ","))
            end
            clangd.cmd = cmd
        end,
    },
}
