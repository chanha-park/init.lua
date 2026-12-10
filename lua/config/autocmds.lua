-- [[ Highlight on yank ]]
-- See `:help vim.highlight.on_yank()`
vim.api.nvim_create_autocmd('TextYankPost', {
    callback = function()
        vim.hl.hl_op()
    end,
    group = vim.api.nvim_create_augroup('YankHighlight', { clear = true }),
    pattern = '*',
})

-- XXX: refer https://github.com/neovim/neovim/issues/20726
vim.api.nvim_create_autocmd('TermOpen', {
    callback = function()
        vim.opt.foldmethod = 'manual'
    end,
    group = vim.api.nvim_create_augroup('PreventHang', { clear = true }),
    pattern = '*',
})

vim.api.nvim_create_autocmd('FileType', {
    callback = function()
        vim.treesitter.start()
        vim.opt.foldmethod = 'expr'
        vim.opt.foldexpr = 'v:lua.vim.treesitter.foldexpr()'
    end,
    group = vim.api.nvim_create_augroup('StartTreesitter', { clear = true }),
    pattern = { 'lua', 'markdown', 'yaml', 'c', 'cpp', 'bash', 'rust' },
})
