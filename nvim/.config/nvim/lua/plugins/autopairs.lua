return {
    "windwp/nvim-autopairs",
    event = "InsertEnter",
    dependencies = { "hrsh7th/nvim-cmp" },
    config = function()
        local npairs = require("nvim-autopairs")

        npairs.setup({
            check_ts = true, -- Enable treesitter integration
            ts_config = {
                lua = { "string" },
                javascript = { "template_string" },
                java = false,
            },
            disable_filetype = { "TelescopePrompt", "vim" },
            disable_in_replace_mode = true,
            enable_check_bracket_line = true,
            enable_moveright = true,
            enable_afterquote = true,
            map_cr = true,
            map_bs = true,
            map_c_h = false,
        })

        -- Integration with nvim-cmp
        local cmp_autopairs = require("nvim-autopairs.completion.cmp")
        local cmp = require("cmp")
        cmp.event:on("confirm_done", cmp_autopairs.on_confirm_done())
    end,
}
