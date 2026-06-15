return {
    'NANDquark/nvim-dap-odin',
    dependencies = { 'mfussenegger/nvim-dap' },
    config = function()
        require('nvim-dap-odin').setup({
            build_flags = '-debug',
            notifications = true,
        })
    end,
}
