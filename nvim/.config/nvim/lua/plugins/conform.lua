return {
    {
        {
            'stevearc/conform.nvim',
            opts = {
                formatters_by_ft = {
                    mustache = { 'djlint' },
                    ['html.mustache'] = { 'djlint' },
                    handlebars = { 'djlint' },
                    htmldjango = { 'djlint' },

                    javascript = { 'biome' },
                    javascriptreact = { 'biome' },
                    typescript = { 'biome' },
                    typescriptreact = { 'biome' },
                    json = { 'biome' },
                    jsonc = { 'biome' },
                    css = { 'biome' },
                    scss = { 'biome' },
                    html = { 'biome' },
                    gotmpl = { 'djlint' },
                },

                formatters = {
                    djlint = {
                        command = 'djlint',
                        args = {
                            '--reformat',
                            '-',
                            '--profile',
                            'handlebars',
                        },
                        stdin = true,
                    },
                },
            },
        },
    },
}
