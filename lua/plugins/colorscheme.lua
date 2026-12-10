return {
    {
        'ribru17/bamboo.nvim',
        lazy = false,
        priority = 1000,
        opts = {
            style = 'vulgaris', -- 'vulgaris' (regular) / 'multiplex' (greener)
            code_style = {
                conditionals = 'none',
            },
            highlights = {
                WinSeparator = { fg = '$green' },
            },
        },
        config = function(_, opts)
            require('bamboo').setup(opts)
            require('bamboo').load()
        end,
    },
}
