return {
    {
        'folke/noice.nvim',
        event = 'VeryLazy',
        opts = {
            cmdline = {
                view = 'cmdline',
                position = { row = -1 },
            },
            presets = {
                lsp_doc_border = true,
            },
            lsp = {
                signature = {
                    enabled = true,
                    trigger = true,
                    luasnip = true,
                },
                view = 'hover',
                opts = {
                    position = { row = 1, col = 1 },
                    relative = 'cursor',
                    anchor = 'SW',
                },
            },
        },
    },

    {
        -- added this to configure lazygit colours
        'folke/snacks.nvim',
        ---@type snacks.Config
        opts = {
            lazygit = {
                -- your lazygit configuration comes here
                -- or leave it empty to use the default settings
                -- refer to the configuration section below
                configure = true,
                theme = {
                    [241] = { fg = 'special' },
                    activeBorderColor = { fg = 'Constant', bold = true },
                },
            },
            bigfile = {
                file_size = 10 * 1024 * 1024,
                line_length = 100 * 1000,
            },
        },
    },
}
