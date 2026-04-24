return {
    "nvim-telescope/telescope.nvim",
    tag = "0.1.8",
    dependencies = { "nvim-lua/plenary.nvim" },

    keys = {
        -- Standard Find Files (respects gitignore)
        { "<leader>ff", "<cmd>Telescope find_files<cr>",                                        desc = "Find files" },
        -- New: Find ALL Files (Hidden + Ignored + Symlinks)
        { "<leader>fa", "<cmd>Telescope find_files follow=true no_ignore=true hidden=true<cr>", desc = "Find all files" },
        { "<leader>fg", "<cmd>Telescope live_grep<cr>",                                         desc = "Find text (Grep)" },
        { "<leader>fb", "<cmd>Telescope buffers<cr>",                                           desc = "Find buffers" },
        { "<leader>fh", "<cmd>Telescope help_tags<cr>",                                         desc = "Find help" },
    },

    config = function()
        require("telescope").setup({
            defaults = {
                file_ignore_patterns = { "node_modules", ".git" },
                prompt_prefix = "   ",
                selection_caret = "  ",
                entry_prefix = "  ",
            },
            -- THIS IS THE FIX
            pickers = {
                find_files = {
                    hidden = true, -- Finds dotfiles (like .config)
                    follow = true, -- Follows symlinks to other folders
                    -- no_ignore = true, -- Uncomment this if you want to search files inside .gitignore by default
                }
            }
        })
    end
}
