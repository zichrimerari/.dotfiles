return {
    "akinsho/toggleterm.nvim",
    version = "*",
    config = function()
        require("toggleterm").setup({
            -- Size can be a number or function which is passed the current terminal
            size = 20,

            -- The key to toggle the terminal open and closed
            open_mapping = [[<C-\>]],

            -- Styling
            hide_numbers = true, -- hide the number column in toggleterm buffers
            shade_filetypes = {},
            shade_terminals = true, -- dim the background slightly
            shading_factor = 2,
            start_in_insert = true,
            insert_mappings = true, -- whether or not the open mapping applies in insert mode
            persist_size = true,

            -- Direction: 'vertical' | 'horizontal' | 'tab' | 'float'
            direction = "float",

            -- Floating window styling
            float_opts = {
                border = "curved", -- 'single' | 'double' | 'shadow' | 'curved'
                winblend = 0,
            },

            -- WINDOWS SPECIFIC: Ensure it uses PowerShell if that's your preference
            -- If you already set shell in options.lua, you can remove this line.
            shell = " pwsh.exe ",
        })

        -- =========================================================================
        -- KEYMAPPINGS FOR TERMINAL NAVIGATION
        -- =========================================================================
        -- This allows you to move between the terminal and your code editors
        -- using C-h, C-j, C-k, C-l, just like normal windows.

        function _G.set_terminal_keymaps()
            local opts = { buffer = 0 }
            vim.keymap.set('t', '<esc>', [[<C-\><C-n>]], opts)
            vim.keymap.set('t', 'jk', [[<C-\><C-n>]], opts)
            vim.keymap.set('t', '<C-h>', [[<Cmd>wincmd h<CR>]], opts)
            vim.keymap.set('t', '<C-j>', [[<Cmd>wincmd j<CR>]], opts)
            vim.keymap.set('t', '<C-k>', [[<Cmd>wincmd k<CR>]], opts)
            vim.keymap.set('t', '<C-l>', [[<Cmd>wincmd l<CR>]], opts)
            vim.keymap.set('t', '<C-w>', [[<C-\><C-n><C-w>]], opts)
        end

        -- Apply these mappings only when a term opens
        vim.cmd('autocmd! TermOpen term://* lua set_terminal_keymaps()')


        -- =========================================================================
        -- CUSTOM TERMINALS (The "DX Boost")
        -- =========================================================================

        -- 1. LAZYGIT INTEGRATION
        -- Usage: Press <leader>g to open LazyGit in a floating window
        local Terminal = require("toggleterm.terminal").Terminal
        local lazygit = Terminal:new({
            cmd = "lazygit",
            hidden = true,
            direction = "float",
            float_opts = {
                border = "double",
            },
            -- function to run on opening the terminal
            on_open = function(term)
                vim.cmd("startinsert!")
                vim.api.nvim_buf_set_keymap(term.bufnr, "n", "q", "<cmd>close<CR>", { noremap = true, silent = true })
            end,
            -- function to run on closing the terminal
            on_close = function(term)
                vim.cmd("startinsert!")
            end,
        })

        function _lazygit_toggle()
            lazygit:toggle()
        end

        vim.keymap.set("n", "<leader>g", "<cmd>lua _lazygit_toggle()<CR>",
            { noremap = true, silent = true, desc = "Toggle LazyGit" })

        -- 2. PYTHON RUNNER (Optional)
        -- Usage: Press <leader>py to run the current python file in a floating term
        local python_runner = Terminal:new({
            cmd = "python " .. vim.fn.expand("%"), -- Runs current file
            hidden = true,
            direction = "float",
            close_on_exit = false -- Keep window open so you can see the error/output
        })

        function _python_toggle()
            -- Update the command to the current file every time we toggle
            python_runner.cmd = "python " .. vim.fn.expand("%")
            python_runner:toggle()
        end

        -- Uncomment if you want this specific binding
        -- vim.keymap.set("n", "<leader>py", "<cmd>lua _python_toggle()<CR>", {desc = "Run current Python file"})
    end
}
