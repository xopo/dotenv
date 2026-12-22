return {
    {
        'NANDquark/nvim-dap-odin',
        dependencies = { 'mfussenegger/nvim-dap' },
        enabled = true,
        config = function()
            require('nvim-dap-odin').setup({
                build_flags = '-debug',
                notifications = true,
            })
        end,
    },
    {
        'stevearc/conform.nvim',
        -- enabled = false,
        opts = {
            notify_on_error = false,
            -- Odinfmt gets its configuration from odinfmt.json. It defaults
            -- writing to stdout but needs to be told to read from stdin.
            formatters = {
                odinfmt = {
                    -- Change where to find the command if it isn't in your path.
                    command = 'odinfmt',
                    args = { '-stdin' },
                    stdin = true,
                },
            },
            -- and instruct conform to use odinfmt.
            formatters_by_ft = {
                odin = { 'odinfmt' },
            },
        },
    },
}
