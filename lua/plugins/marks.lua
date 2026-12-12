local api = vim.api

local function toggle_mark(global)
    local buf = api.nvim_get_current_buf()
    local row, col = unpack(api.nvim_win_get_cursor(0))
    local first = string.byte(global and "A" or "a")
    local last = first + 25

    local available
    local deleted = false

    for i = first, last do
        local name = string.char(i)
        local pos = api.nvim_buf_get_mark(buf, name)

        if pos[1] == row then
            if global then
                api.nvim_del_mark(name)
            else
                api.nvim_buf_del_mark(buf, name)
            end
            deleted = true
        else
            local used = global and api.nvim_get_mark(name, {})[1] or pos[1]

            if used == 0 and not available then
                available = name
            end
        end
    end

    if not deleted then
        if not available then
            vim.notify("No available marks", vim.log.levels.WARN)
            return
        end

        api.nvim_buf_set_mark(buf, available, row, col, {})
    end

    require("marks").refresh()
end

local function clear_marks(global)
    if global and vim.fn.confirm("Clear all global marks?", "&Yes\n&No", 2) ~= 1 then
        return
    end

    vim.cmd(global and "delmarks A-Z" or "delmarks a-z")
    require("marks").refresh()
end

local function find_bookmarks()
    local ok = pcall(function()
        local telescope = require("telescope")
        telescope.load_extension("bookmarks")
        telescope.extensions.bookmarks.list()
    end)

    if not ok then
        require("bookmarks").bookmark_list()
    end
end

return {
    {
        "chentoast/marks.nvim",
        event = "VeryLazy",
        opts = {
            default_mappings = false,
            cyclic = true,
        },
        keys = {
            -- Toggle
            {
                "<leader>mtm",
                function()
                    toggle_mark(false)
                end,
                desc = "Local Mark",
            },
            {
                "<leader>mtM",
                function()
                    toggle_mark(true)
                end,
                desc = "Global Mark",
            },

            -- Clear
            {
                "<leader>mcm",
                function()
                    clear_marks(false)
                end,
                desc = "Local Marks",
            },
            {
                "<leader>mcM",
                function()
                    clear_marks(true)
                end,
                desc = "Global Marks",
            },

            -- Find
            {
                "<leader>mfm",
                "<leader>sm",
                remap = true,
                desc = "Marks",
            },

            -- Navigation
            {
                "<leader>mnm",
                function()
                    require("marks").next()
                end,
                desc = "Mark",
            },
            {
                "<leader>mpm",
                function()
                    require("marks").prev()
                end,
                desc = "Mark",
            },
        },
    },

    {
        "tomasky/bookmarks.nvim",
        event = "VimEnter",
        opts = {
            save_on_exit = true,
            virt_text = true,
            on_attach = function() end,
        },
        keys = {
            -- Toggle
            {
                "<leader>mtb",
                function()
                    require("bookmarks").bookmark_toggle()
                end,
                desc = "Bookmark",
            },

            -- Clear
            {
                "<leader>mcb",
                function()
                    require("bookmarks").bookmark_clean()
                end,
                desc = "Bookmarks",
            },

            -- Find
            {
                "<leader>mfb",
                find_bookmarks,
                desc = "Bookmarks",
            },

            -- Navigation
            {
                "<leader>mnb",
                function()
                    require("bookmarks").bookmark_next()
                end,
                desc = "Bookmark",
            },
            {
                "<leader>mpb",
                function()
                    require("bookmarks").bookmark_prev()
                end,
                desc = "Bookmark",
            },

            -- Annotation
            {
                "<leader>ma",
                function()
                    require("bookmarks").bookmark_ann()
                end,
                desc = "Annotate Bookmark",
            },
        },
    },

    {
        "folke/which-key.nvim",
        opts = {
            spec = {
                { "<leader>m", group = "Marks / Bookmarks" },
                { "<leader>mt", group = "Toggle" },
                { "<leader>mc", group = "Clear" },
                { "<leader>mf", group = "Find" },
                { "<leader>mn", group = "Next" },
                { "<leader>mp", group = "Previous" },
            },
        },
    },
}
