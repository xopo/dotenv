return {
    {
        'nvim-treesitter/nvim-treesitter',
        opts = {
            ensure_installed = { 'html', 'tsx', 'javascript', 'typescript', 'xml', 'toml', 'mustache' },
            highlight = { enable = true },
            matchup = { enable = true },
        },
    },
    {
        'nvim-treesitter/nvim-treesitter-context',
        dependencies = { 'nvim-treesitter/nvim-treesitter' },
    },
    {
        'neovim/nvim-lspconfig',
        opts = {
            servers = {
                emmet_language_server = {
                    filetypes = {
                        'html',
                        'css',
                        'javascriptreact',
                        'typescriptreact',
                        'mustache',
                    },
                    init_options = {
                        includeLanguages = {
                            mustache = 'html',
                            ['html.mustache'] = 'html',
                        },
                    },
                },
            },
        },
    },
    {
        'mustache/vim-mustache-handlebars',
        enabled = true,
        ft = { 'mustache', 'handlebars', 'hbs' },
    },
}
