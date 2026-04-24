return {
    "kylechui/nvim-surround",
    version = "*", -- Use stable releases
    event = "VeryLazy",
    config = function()
        require("nvim-surround").setup({
            -- Default keymaps:
            -- ys{motion}{char} - Add surround
            -- ds{char} - Delete surround
            -- cs{target}{replacement} - Change surround
            -- Visual mode: S{char} - Surround selection
        })
    end,
}
--ysiw" - Surround word with quotes
--ysiw( - Surround word with ( spaces )
--ysiw) - Surround word with (no spaces)
--ds" - Delete surrounding quotes
--cs"' - Change " to '
--Visual mode: Select text, press S, then "
