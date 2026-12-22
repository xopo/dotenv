return {
    {
        -- disable highlight for go - should be for tmpl go-tmpl and avoid highlight all tags
        'neovim/nvim-lspconfig',
        opts = {
            setup = {
                gopls = function(_, opts)
                    opts.on_attach = function(client, bufnr)
                        if vim.bo[bufnr].filetype == 'gotmpl' then
                            client.server_capabilities.documentHighlightProvider = false
                        end
                    end
                end,
            },
        },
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
