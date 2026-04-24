return {
    "kristijanhusak/vim-dadbod-ui",
    dependencies = {
        { "tpope/vim-dadbod",                     lazy = true },
        { "kristijanhusak/vim-dadbod-completion", ft = { "sql", "mysql", "plsql" }, lazy = true },
    },
    cmd = {
        "DBUI",
        "DBUIToggle",
        "DBUIAddConnection",
        "DBUIFindBuffer",
    },
    init = function()
        vim.g.db_ui_use_nerd_fonts = 1
    end,
    config = function()
        -- Keymaps for easy access
        vim.keymap.set("n", "<leader>db", ":DBUIToggle<CR>", { desc = "Toggle DBUI" })
        vim.keymap.set("n", "<leader>df", ":DBUIFindBuffer<CR>", { desc = "Find DB Buffer" })
        vim.keymap.set("n", "<leader>dr", ":DBUIRenameBuffer<CR>", { desc = "Rename DB Buffer" })
        vim.keymap.set("n", "<leader>dq", ":DBUILastQueryInfo<CR>", { desc = "Last Query Info" })
    end,
}
