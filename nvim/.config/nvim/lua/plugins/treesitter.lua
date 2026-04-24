return {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",  -- CRITICAL: Explicitly specify main branch
    lazy = false,     -- Do NOT lazy-load treesitter
    build = ":TSUpdate",
    
    config = function()
        local ts = require('nvim-treesitter')
        
        -- Install parsers for your languages
        ts.install({
            'lua', 'vim', 'vimdoc', 'markdown', 'markdown_inline',
            'bash', 'python', 'javascript', 'typescript', 
            'html', 'css', 'json', 'yaml',
            'go', 'rust', 'java', 'sql'  -- Your requested languages
        })
        
        -- Enable highlighting via FileType autocmd
        vim.api.nvim_create_autocmd('FileType', {
            pattern = { 
                'lua', 'vim', 'markdown', 'bash', 'python', 
                'javascript', 'typescript', 'html', 'css', 'json',
                'go', 'rust', 'java', 'sql'
            },
            callback = function()
                vim.treesitter.start()
            end,
        })
        
        -- Enable indentation (experimental)
        vim.api.nvim_create_autocmd('FileType', {
            pattern = { 
                'lua', 'python', 'javascript', 'typescript',
                'go', 'rust', 'java'
            },
            callback = function()
                vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
            end,
        })
    end,
}
