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
    callback = function(ev)
        local lang = vim.treesitter.language.get_lang(ev.match)
        if not (lang and vim.treesitter.language.add(lang)) then
            return
        end
        vim.treesitter.start(ev.buf, lang)
        vim.wo[0][0].foldmethod = 'expr'
        vim.wo[0][0].foldexpr = 'v:lua.vim.treesitter.foldexpr()'
    end,
    group = vim.api.nvim_create_augroup('StartTreesitter', { clear = true }),
})
