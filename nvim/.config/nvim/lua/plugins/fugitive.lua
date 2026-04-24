return {
    "tpope/vim-fugitive",
    cmd = { "Git", "G", "Gdiffsplit", "Gread", "Gwrite", "Ggrep", "GMove", "GDelete", "GBrowse" },
    keys = {
        { "<leader>gs", ":Git<CR>", desc = "Git status" },
        { "<leader>gc", ":Git commit<CR>", desc = "Git commit" },
        { "<leader>gp", ":Git push<CR>", desc = "Git push" },
        { "<leader>gl", ":Git pull<CR>", desc = "Git pull" },
        { "<leader>gb", ":Git blame<CR>", desc = "Git blame" },
        { "<leader>gd", ":Gdiffsplit<CR>", desc = "Git diff" },
    },
}
