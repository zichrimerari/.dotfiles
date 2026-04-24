return {
    "nvim-lualine/lualine.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
        local colors = {
            fg      = "#c0caf5",
            fg_dim  = "#565f89",
            accent  = "#7aa2f7",
            warn    = "#e0af68",
            error   = "#f7768e",
            ok      = "#9ece6a",
            none    = "NONE",
        }

        local theme = {
            normal   = { a = { fg = colors.accent, bg = colors.none, gui = "bold" },
                         b = { fg = colors.fg,     bg = colors.none },
                         c = { fg = colors.fg_dim, bg = colors.none } },
            insert   = { a = { fg = colors.ok,     bg = colors.none, gui = "bold" } },
            visual   = { a = { fg = colors.warn,   bg = colors.none, gui = "bold" } },
            replace  = { a = { fg = colors.error,  bg = colors.none, gui = "bold" } },
            command  = { a = { fg = colors.fg,     bg = colors.none, gui = "bold" } },
            inactive = { a = { fg = colors.fg_dim, bg = colors.none },
                         b = { fg = colors.fg_dim, bg = colors.none },
                         c = { fg = colors.fg_dim, bg = colors.none } },
        }

        -- mode indicator as colored dot
        local mode_map = {
            NORMAL   = "● NORMAL", INSERT  = "● INSERT",
            VISUAL   = "● VISUAL", ["V-LINE"] = "● V-LINE",
            ["V-BLOCK"] = "● V-BLOCK", REPLACE = "● REPLACE",
            COMMAND  = "● COMMAND", TERMINAL = "● TERMINAL",
        }

        require("lualine").setup({
            options = {
                theme                = theme,
                component_separators = { left = "", right = "" },
                section_separators   = { left = "", right = "" },
                globalstatus         = true,
                disabled_filetypes   = {
                    statusline = { "dashboard", "alpha", "NvimTree", "lazy" },
                },
            },
            sections = {
                lualine_a = {
                    {
                        "mode",
                        fmt = function(str)
                            return mode_map[str] or ("● " .. str)
                        end,
                    },
                },
                lualine_b = {
                    { "branch", icon = "", color = { fg = colors.fg_dim } },
                },
                lualine_c = {
                    {
                        "filename",
                        file_status = true,
                        path        = 1,              -- relative path
                        symbols     = { modified = "  ", readonly = "  ", unnamed = "  " },
                        color       = { fg = colors.fg },
                    },
                    {
                        "diff",
                        colored  = true,
                        symbols  = { added = " ", modified = " ", removed = " " },
                        diff_color = {
                            added    = { fg = colors.ok },
                            modified = { fg = colors.warn },
                            removed  = { fg = colors.error },
                        },
                    },
                },
                lualine_x = {
                    {
                        "diagnostics",
                        sources  = { "nvim_diagnostic" },
                        symbols  = { error = " ", warn = " ", info = " ", hint = "󰌵 " },
                        colored  = true,
                    },
                    {
                        "filetype",
                        colored   = false,
                        icon_only = false,
                        color     = { fg = colors.fg_dim },
                    },
                },
                lualine_y = {
                    { "progress", color = { fg = colors.fg_dim } },
                },
                lualine_z = {
                    { "location", color = { fg = colors.fg_dim } },
                },
            },
            inactive_sections = {
                lualine_c = {
                    { "filename", color = { fg = colors.fg_dim }, path = 1 },
                },
                lualine_x = {
                    { "location", color = { fg = colors.fg_dim } },
                },
            },
        })
    end,
}
