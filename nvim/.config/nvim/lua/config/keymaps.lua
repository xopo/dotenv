-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that arej always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

--local mak = require('macaltkey')
-- use mak to map alt keys stuff
-- mak.keymap.set("n", "<a-a>", {mapping}, {opts}, {opts2})

local map = vim.keymap.set

-- move around in insert when Ctrl is pressed
-- vim.keymap.set('i', '<C-h>', '<C-o>h')
-- vim.keymap.set('i', '<C-j>', '<C-o>j')
-- vim.keymap.set('i', '<C-k>', '<C-o>k')
-- vim.keymap.set('i', '<C-l>', '<C-o>l')
vim.keymap.set('i', '<C-w>h', '<C-o><C-w>h')
vim.keymap.set('i', '<C-w>j', '<C-o><C-w>j')
vim.keymap.set('i', '<C-w>k', '<C-o><C-w>k')
vim.keymap.set('i', '<C-w>l', '<C-o><C-w>l')

-- map('n', 'Q', 'q', { desc = 'Record macro (prev q)' })
-- map('n', 'q', '<Nop>', { desc = 'Disabled (pls use Q for macros)' })

-- move visual selected lines
map('v', 'J', ":m '>+1<CR>gv=gv")
map('v', 'K', ":m '<-2<CR>gv=gv")

-- map Q to record macro instead of q
-- vim.api.nvim_set_keymap("n", "q", "<nop>", { noremap = true, silent = true })
-- vim.api.nvim_set_keymap("n", "Q", "q", { noremap = true, silent = true })
-- map jj to exit insert mode
map('i', 'jj', '<esc>')

-- map move keys and center
map('n', '<C-u>', '<C-u>zz')
map('n', '<C-d>', '<C-d>zz')
map('n', '<C-f>', '<C-f>zz')
map('n', '<C-b>', '<C-b>zz')

-- json shortcuts
map('n', '<space>jsl', '<cmd>:.! jq .<cr>', { desc = 'json inline prettyfy' })
map('n', '<space>jsb', "<cmd>:'<,'>! jq .<cr>", { desc = 'json block prettyfy' })
map('n', '<space>jsf', '<cmd>:%! jq .<cr>', { desc = 'json file prettyfy' })

map('n', '<space>jml', '<cmd>:.! jq -c .<cr>', { desc = 'json inline minify' })
map('n', '<space>jmb', "<cmd>:'<,'>! jq -c .<cr>", { desc = 'json block minify' })
map('n', '<space>jmf', '<cmd>:%! jq -c .<cr>', { desc = 'json file prettyfy' })

-- map('n', '<space>jss', '<cmd>:!jq -c .<cr>', { des = 'json stringify block' })
-- file editor default open shortcut set to Yazi
-- map('n', '<space>yy', '<CMD>Yazi<CR>')
map('n', '<space>fe', '<CMD>Yazi<CR>')

-- undotree
map('n', '<space>U', ':UndotreeToggle<CR>', { desc = 'toggle undo tree' })

map('n', '<space>w', function()
    vim.cmd('w')
    vim.cmd('source %')
end, { desc = 'save and source file' })

map('n', '<space>gwwc', ':GitWorktreeCreate<CR>', { desc = 'Worktree Create' })
map('n', '<space>gwws', ':GitWorktreeSwitch<CR>', { desc = 'Worktree Switch' })

map({ 'i', 'n', 's' }, '<esc>', function()
    if vim.fn.mode() == 'n' then
        vim.api.nvim_buf_clear_namespace(0, vim.api.nvim_create_namespace('nvim.multicursor'), 0, -1)
    end

    vim.cmd('noh')

    LazyVim.cmp.actions.snippet_stop()

    return '<esc>'
end, { expr = true, desc = 'Escape and Clear hlsearch' })
