return {
    {
        'LazyVim/LazyVim',
        opts = function()
            local ok, extra = pcall(require, 'lazyvim.plugins.extras.lang.go')
            if ok then
                -- disable the semantic-token workaround
            end
        end,
    },

    -- {
    --     'neovim/nvim-lspconfig',
    --     opts = {
    --         setup = {
    --             gopls = function() return true end,
    --         },
    --     },
    -- },
}
