return {
    "nickkadutskyi/jb.nvim",
    lazy = false,
    priority = 1000,
    config = function()
        require("jb").setup({
            transparent = true, -- replaces your manual nvim_set_hl overrides
            disable_hl_args = {
                bold = false,
                italic = true,
            },
        })
        vim.cmd("colorscheme jb")
        -- Add this after vim.cmd("colorscheme jb")
        local clear_bg = { bg = "NONE", ctermbg = "NONE" }
        local groups = {
            "MsgArea", -- Command line area
            "StatusLine", -- The bar itself
            "StatusLineNC", -- Inactive bars
            "NormalFloat", -- Floating windows (optional)
            "FloatBorder", -- Floating window borders (optional)
        }

        for _, group in ipairs(groups) do
            vim.api.nvim_set_hl(0, group, clear_bg)
        end
        -- =========================================================
        -- NETRW OVERRIDES
        -- =========================================================
        vim.api.nvim_create_autocmd("FileType", {
            pattern = "netrw",
            callback = function()
                vim.api.nvim_set_hl(0, "netrwDir", { fg = "#6BAFBD" })                   -- directories
                vim.api.nvim_set_hl(0, "netrwExe", { fg = "#A8C373" })                   -- executables
                vim.api.nvim_set_hl(0, "netrwSymLink", { fg = "#E5C07B" })               -- symlinks
                vim.api.nvim_set_hl(0, "netrwPlain", { fg = "#BCBCBC" })                 -- plain files
                vim.api.nvim_set_hl(0, "netrwMarkFile", { fg = "#DE6B48", bold = true }) -- marked files
            end,
        })
    end,
}
