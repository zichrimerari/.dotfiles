return {
    "MeanderingProgrammer/render-markdown.nvim",
    dependencies = { 
        "nvim-treesitter/nvim-treesitter", 
        "nvim-tree/nvim-web-devicons" 
    },
    ft = { "markdown", "quarto" }, -- Only load for markdown files
    config = function()
        require("render-markdown").setup({
            -- Basic visual settings
            heading = {
                -- Uses high-contrast icons for headings
                icons = { "󰲡 ", "󰲣 ", "󰲥 ", "󰲧 ", "󰲩 ", "󰲫 " },
                -- Makes the background of the heading line transparent to match your theme
                backgrounds = {
                    "DiffAdd",
                    "DiffChange",
                    "DiffDelete",
                    "DiffText",
                    "Visual",
                    "Comment",
                },
            },
            code = {
                sign = false,
                width = "block",
                right_pad = 4,
                -- Matches your preference for minimalist development interfaces
                border = "thin",
            },
            checkbox = {
                enabled = true,
                unchecked = { icon = "󰄱 " },
                checked = { icon = "󰄲 " },
            },
            -- This section creates the "Datalore" feel with clean borders and no clutter
            pipe_table = {
                preset = "round",
                border = {
                    "┌", "┬", "┐",
                    "├", "┼", "┤",
                    "└", "┴", "┘",
                    "│", "─",
                },
            },
            -- Ensures syntax is shown for the line you are currently editing
            anti_conceal = {
                enabled = true,
            },
            win_options = {
                conceallevel = {
                    default = 2,
                    rendered = 2,
                },
            },
        })

        -- Custom highlight overrides to ensure it plays nice with your transparent Gruber-Darker
        vim.api.nvim_set_hl(0, "RenderMarkdownCode", { bg = "NONE" })
        vim.api.nvim_set_hl(0, "RenderMarkdownCodeInline", { bg = "NONE", fg = "#f5f5f5" })
    end,
}
