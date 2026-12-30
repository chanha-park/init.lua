-- [[ Basic Keymaps ]]
-- Keymaps for better default experience
-- See `:help vim.keymap.set()`
vim.keymap.set({ 'n', 'v' }, '<Space>', '<Nop>', { silent = true })

vim.keymap.set('n', 'n', 'nzz')
vim.keymap.set('n', 'N', 'Nzz')

vim.keymap.set('n', '<leader>dd', ':bn|bd #<CR>', { silent = true })

local open_terminal_lcd = function()
    vim.cmd([[
        lcd %:p:h
        terminal
        startinsert
    ]])
end

vim.keymap.set(
    'n',
    '<leader>tt',
    open_terminal_lcd,
    { desc = 'Open terminal in the directory of current file' }
)

local function decrease_win_width()
    local cur = vim.api.nvim_win_get_width(0)
    vim.api.nvim_win_resize(0, cur - vim.v.count1, -1)
end
local function increase_win_width()
    local cur = vim.api.nvim_win_get_width(0)
    vim.api.nvim_win_resize(0, cur + vim.v.count1, -1)
end
local function decrease_win_height()
    local cur = vim.api.nvim_win_get_height(0)
    vim.api.nvim_win_resize(0, -1, cur - vim.v.count1)
end
local function increase_win_height()
    local cur = vim.api.nvim_win_get_height(0)
    vim.api.nvim_win_resize(0, -1, cur + vim.v.count1)
end

vim.keymap.set(
    'n',
    '<A-S-h>',
    decrease_win_width,
    { desc = 'Resize window Left' }
)
vim.keymap.set(
    'n',
    '<A-S-l>',
    increase_win_width,
    { desc = 'Resize window Right' }
)
vim.keymap.set(
    'n',
    '<A-S-k>',
    decrease_win_height,
    { desc = 'Resize window Up' }
)
vim.keymap.set(
    'n',
    '<A-S-j>',
    increase_win_height,
    { desc = 'Resize window Down' }
)

vim.keymap.set(
    'n',
    '<A-S-o>',
    ':tab split<CR>',
    { desc = 'Open current buffer in a new tab' }
)

vim.keymap.set(
    { 'n', 'i' },
    '<MiddleMouse>',
    '<Nop>',
    { desc = 'Disable Middle Mouse Paste' }
)

vim.keymap.set('v', 'g"', 'c""<ESC>P', { desc = 'Surround by DoubleQuote' })
vim.keymap.set('v', "g'", "c''<ESC>P", { desc = 'Surround by SingleQuote' })
vim.keymap.set('v', 'g`', 'c``<ESC>P', { desc = 'Surround by Backtick' })
vim.keymap.set('v', 'g(', 'c()<ESC>P', { desc = 'Surround by Parenthesis' })
vim.keymap.set('v', 'g{', 'c{}<ESC>P', { desc = 'Surround by Brace' })
vim.keymap.set('v', 'g[', 'c[]<ESC>P', { desc = 'Surround by SquareBracket' })
vim.keymap.set('v', 'g<', 'c<><ESC>P', { desc = 'Surround by AngleBracket' })

vim.api.nvim_create_user_command(
    'Scrollbind',
    'windo set scrollbind!',
    { desc = 'scrollbind every window', force = false }
)

vim.keymap.set(
    'n',
    '<leader>oo',
    ':Oil<CR>',
    { desc = "open 'Oil' file browser" }
)

local function move_tab(n)
    local cur = vim.fn.tabpagenr()
    local last = vim.fn.tabpagenr('$')
    vim.cmd.tabnext((cur - 1 + n) % last + 1)
end

vim.keymap.set('n', 'g<C-l>', function()
    move_tab(vim.v.count1)
end, { desc = 'next tab' })
vim.keymap.set('n', 'g<C-h>', function()
    move_tab(-vim.v.count1)
end, { desc = 'previous tab' })

vim.keymap.set('c', '<C-a>', '<Home>', { desc = 'start of line' })
-- vim.keymap.set('c', '<C-e>', '<End>', { desc = 'end of line' })
vim.keymap.set('c', '<C-b>', '<Left>', { desc = 'back one character' })
vim.keymap.set('c', '<C-f>', '<Right>', { desc = 'forward one character' })
vim.keymap.set('c', '<A-b>', '<S-Left>', { desc = 'back one word' })
vim.keymap.set('c', '<A-f>', '<S-Right>', { desc = 'forward one word' })
