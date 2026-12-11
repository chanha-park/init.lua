local function ts_select(key, query)
    return {
        key,
        function()
            require('nvim-treesitter-textobjects.select').select_textobject(
                query,
                'textobjects'
            )
        end,
        mode = { 'x', 'o' },
        desc = 'Select ' .. query,
    }
end

local function ts_swap_next(query)
    return function()
        require('nvim-treesitter-textobjects.swap').swap_next(
            query,
            'textobjects'
        )
    end
end

local function ts_swap_previous(query)
    return function()
        require('nvim-treesitter-textobjects.swap').swap_previous(
            query,
            'textobjects'
        )
    end
end

return {
    {
        -- Highlight, edit, and navigate code
        'nvim-treesitter/nvim-treesitter',
        branch = 'main',
        build = ':TSUpdate',
    },
    {
        'nvim-treesitter/nvim-treesitter-textobjects',
        branch = 'main',
        init = function()
            -- vim.g.no_plugin_maps = true
            vim.g.no_rust_maps = true
        end,
        opts = {
            move = {
                set_jumps = true,
            },
        },
        keys = {
            ts_select('af', '@function.outer'),
            ts_select('if', '@function.inner'),
            ts_select('aa', '@parameter.outer'),
            ts_select('ia', '@parameter.inner'),
            ts_select('ac', '@comment.outer'),
            ts_select('ic', '@comment.inner'),
            {
                '<leader>l',
                ts_swap_next('@parameter.inner'),
                mode = { 'n', 'x' },
                desc = 'Swap next parameter',
            },
            {
                '<leader>h',
                ts_swap_previous('@parameter.inner'),
                mode = { 'n', 'x' },
                desc = 'Swap previous parameter',
            },
        },
        config = function()
            --
        end,
    },
}
