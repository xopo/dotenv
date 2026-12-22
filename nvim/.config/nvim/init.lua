-- bootstrap lazy.nvim, LazyVim and your plugins
require('config.lazy')

if vim.g.vscode then
-- vscode specific settings
else
    -- terminal extensions
    vim.wo.number = true
    vim.wo.relativenumber = true
    vim.opt.mouse = 'a'
    vim.opt.wrap = true

    local lspconfig = require('lspconfig')

    lspconfig.vtsls.setup({
        settings = {
            javascript = {
                updateImportsOnFileMove = { enabled = 'always' },
                suggest = { completeFunctionCalls = true },
            },
            typescript = {
                updateImportsOnFileMove = { enabled = 'always' },
                suggest = { completeFunctionCalls = true },
            },
        },
    })
end

vim.filetype.add({
    extension = {
        tmpl = 'gotmpl',
        html = function(path, bufnr)
            -- Check if the file contains go template patterns
            local line = vim.api.nvim_buf_get_lines(bufnr, 0, 1, false)[1]
            if line and line:match('{{.*}}') then return 'gotmpl' end
            return 'html'
        end,
    },
})

vim.keymap.set('n', '<Esc>', function()
    local ns = vim.api.nvim_create_namespace('nvim.multicursor')
    if #vim.api.nvim_buf_get_extmarks(0, ns, 0, -1, {}) > 0 then
        vim.api.nvim_buf_clear_namespace(0, ns, 0, -1)
        return
    end
    -- Fallback: keep normal <Esc> behavior (or call your existing <Esc> handler)
    vim.api.nvim_feedkeys(vim.api.replace_termcodes('<Esc>', true, false, true), 'n', false)
end, { desc = 'Exit multicursor on Esc when active' })
