return {
    -- default lsp configs
    {
        'neovim/nvim-lspconfig',
        config = function()
            vim.lsp.config("*", {})
            vim.lsp.enable({
                "clangd",
                "lua_ls",
                "html",
                "cssls",
                "ts_ls",
                "basedpyright",
                "ruff",
                "tinymist"
            })
        end
    },
    {
        'mason-org/mason.nvim',
        opts = {},
        ui = {
            icons = {
                package_installed = "✓",
                package_pending = "➜",
                package_uninstalled = "✗"
            }
        }
    },
    {
        'mason-org/mason-lspconfig.nvim',
        dependencies = {
            'neovim/nvim-lspconfig',
            'mason-org/mason.nvim' },
        opts = {
            ensure_installed = {
                "clangd",
                "lua_ls",
                "html",
                "cssls",
                "ts_ls",
                "basedpyright",
                "ruff",
                "tinymist"
            }
        }
    },



    -- lsp installer
    -- {
    --     'williamboman/mason.nvim',
    --     dependencies = {
    --         'williamboman/mason-lspconfig.nvim',
    --     },
    --     cmd = 'Mason',
    --     config = function()
    --         -- mason
    --         require('mason').setup({
    --             ui = {
    --                 icons = {
    --                     package_installed = '✓',
    --                     package_pending = '➜',
    --                     package_uninstalled = '✗',
    --                 },
    --                 border = 'rounded',
    --                 backdrop = 100,
    --             },
    --         })
    --         local mason_lspconfig = require 'mason-lspconfig'
    --
    --         mason_lspconfig.setup({
    --             ensure_installed = require('config.extensions').lsp_server,
    --             automatic_installation = true, -- Don't auto-install or auto-configure
    --         })
    --
    --         mason_lspconfig.setup {
    --             ensure_installed = { "pyright" }
    --         }
    --         require("lspconfig").pyright.setup {
    --             capabilities = capabilities,
    --         }
    --     end,
    -- },
    --
    -- improve neovim lsp experience
    {
        'nvimdev/lspsaga.nvim',
        event = 'LspAttach',
        config = function()
            require('lspsaga').setup({
                ui = {
                    theme = 'round',
                    border = 'rounded',
                    devicon = true,
                    title = true,
                    winblend = 1,
                    expand = ' ',
                    collapse = ' ',
                    preview = '',
                    code_action = '󰠠 ',
                    diagnostic = ' ',
                    incoming = ' ',
                    outgoing = ' ',
                    hover = ' ',
                },
            })
        end,
    },

    -- inline diagnostic
    {
        'rachartier/tiny-inline-diagnostic.nvim',
        event = 'VeryLazy',
        priority = 1000,
        config = function()
            require('tiny-inline-diagnostic').setup({
                options = {
                    show_source = true,
                    multiple_diag_under_cursor = true,
                    -- break_line = {
                    -- 	enabled = true,
                    -- 	after = 60,
                    -- }
                },
            })
            vim.diagnostic.config({ virtual_text = false }) -- Disable default virtual text
        end,
    },

}
