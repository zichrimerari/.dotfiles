return {
    "lukas-reineke/indent-blankline.nvim",
    main = "ibl",
    config = function()
        vim.api.nvim_set_hl(0, "IblIndent", { fg = "#2d2d2d" })  -- subtle guide
        vim.api.nvim_set_hl(0, "IblScope",  { fg = "#606060" })  -- active scope, slightly brighter

        require("ibl").setup({
            indent = {
                char      = "│",
                highlight = "IblIndent",
            },
            scope = {
                enabled    = true,
                char       = "│",
                highlight  = "IblScope",
                show_start = false,
                show_end   = false,
            },
            exclude = {
                filetypes = { "dashboard", "alpha", "NvimTree", "lazy", "help", "markdown" },
            },
        })
    end,
}
